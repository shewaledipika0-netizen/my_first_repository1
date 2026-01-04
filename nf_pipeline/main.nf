#!/usr/bin/env nextflow

params.reads = "data/sample.fastq.gz"

process FASTQC {

    input:
    path reads

    output:
    path "qc_*"

    script:
    """
    fastqc $reads -o .
    """
}

workflow {

    reads_ch = Channel.fromPath(params.reads)
    FASTQC(reads_ch)
}

