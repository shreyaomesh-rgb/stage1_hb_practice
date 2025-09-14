#!/bin/bash

#The first step is to download your dataset using wget
wget ftp://ftp.sra.ebi.ac.uk/vol1/fastq/SRR135/059/SRR13554759/SRR13554759_1.fastq.gz
wget ftp://ftp.sra.ebi.ac.uk/vol1/fastq/SRR135/059/SRR13554759/SRR13554759_2.fastq.gz

#The next step is to perform quality control on the datasets using fastqc

fastqc SRR13554759_1.fastq.gz -o denovo_fastqc/
fastqc SRR13554759_2.fastq.gz -o denovo_fastqc/

#The next step after generating a qc report is making a directory for trimmed reads and trimming your reads using fastp
mkdir trim

fastp -i denovo_fastqc/SRR13554759_1.fastq.gz -I denovo_fastqc/SRR13554759_2.fastq.gz -o trim/SRR13554759_1_trimmed.fastq.gz -O trim/SRR13554759_2_trimmed.fastq.gz

#The next step is to assemble trimmed reads into contigs using SPAdes
mkdir assembly
spades.py -1 trim/SRR13554759_1.trim.fastq.gz -2 trim/SRR13554759_2.trim.fastq.gz -o assembly -k 40,85

#to detect Anti-microbial resistance gene we need to make a directory called AMR and using abricate carry out the process
mkdir AMR
abricate assembly/contigs.fasta > AMR/amr_results.tab

#to generate the report.txt 
abricate --summary AMR/amr_results.tab > resistance_report.txt
