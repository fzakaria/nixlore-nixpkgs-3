From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysam build fails: cython uses wrong python version
Date: Mon, 17 Feb 2020 20:52:16 +0000
Message-ID: <79548.c587153762@nixpkgs.nixlore.dev>
In-Reply-To: <79548@nixpkgs.nixlore.dev>
References: <79548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79548#issuecomment-587153762
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pysam test also crashes for me. I think this should be reported upstream to pysam as I believe the `samtools import` command was deprecated years ago. The pysam test should therefore be patched to
```
samtools view -bt ex1.fa.fai ex1.sam.gz > ex1.bam
```
