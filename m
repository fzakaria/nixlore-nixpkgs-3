From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysam build fails: cython uses wrong python version
Date: Wed, 12 Feb 2020 15:02:48 +0000
Message-ID: <79548.c585247963@nixpkgs.nixlore.dev>
In-Reply-To: <79548@nixpkgs.nixlore.dev>
References: <79548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79548#issuecomment-585247963
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this @unode !!

Do you have Docker available?

Maybe this will do:
```docker
FROM lnl7/nix:2.2

# To run after image interactively : docker run --rm -it <name of image>

RUN nix-env -iA \
 nixpkgs.git \
 nixpkgs.neovim

RUN mkdir -p /opt/nix && \
 cd /opt/nix && \
 git clone https://github.com/NixOS/nixpkgs.git

RUN cd /opt/nix/nixpkgs && nix-build -I "." -A python37Packages.pysam
```
It crashes with:
```bash
adding 'pysam-0.15.3.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
make: Entering directory '/build/source/tests/pysam_data'
samtools faidx ex1.fa
samtools import ex1.fa.fai ex1.sam.gz ex1.bam
make: *** [Makefile:56: ex1.bam] Segmentation fault (core dumped)
make: *** Deleting file 'ex1.bam'
make: Leaving directory '/build/source/tests/pysam_data'
builder for '/nix/store/964xvqxnbbqv0mpklac7gpahz3vb3rap-python3.6-pysam-0.15.3.drv' failed with exit code 2
```
I have tested with python 37 as well. I have tested it on two different machines besides the docker image, although with quite similar setup. `nix-build` is supposed to be `pure` isn't it?

It looks as if the failure is in some test using samtools under the hood. I also tried using pysam `0.15.4`, and the same error occurs ...

I am also concerned about `cython` automatically downgrading to python2 when not finding the `language_level` property (it's a warning printed to the console while building).

I had the exact same problem with cython downgrading when building svdb in this PR that I am working on, but adding this patch solved it:

* <https://github.com/scalavision/nixpkgs/blob/add-svdb-to-biology-pkgs/pkgs/applications/science/biology/svdb/0001-set-language-version.patch#L17>

This doesn't have dependency on pysam though (as far as I know).
