From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bowtie2 segfaults while building indices
Date: Fri, 17 Nov 2017 20:02:27 +0000
Message-ID: <31773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31773
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

bowtie2 installed/compiled with nix segfaults while indexing a FASTA file.
I also tested the [official release](https://github.com/BenLangmead/bowtie2/releases/download/v2.3.3.1/bowtie2-2.3.3.1-linux-x86_64.zip) and it behaved normally.

Fails with:

```
...
Joining reference sequences
  Time to join reference sequences: 00:00:00
bmax according to bmaxDivN setting: 89
Using parameters --bmax 67 --dcv 1024
  Doing ahead-of-time memory usage test
  Passed!  Constructing with these parameters: --bmax 67 --dcv 1024
Constructing suffix-array element generator
zsh: segmentation fault (core dumped)  bowtie2-build -f file.fna .
```

### Steps to reproduce

* Install bowtie2
* Download https://www.ncbi.nlm.nih.gov/nucest/D37522.1?report=fasta and save as `file.fna`
* Run `bowtie2-build -f file.fna .`

## Technical details

Ran on a CentOS 6.5 machine with nix setup in a non-standard location (not `/nix`)
bowtie2 compiled against 1b8c7786ee75b834a76b443381aa7033372dffae and [bowtie2/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/biology/bowtie2/default.nix) obtained from latest `nixpkgs` commit.

nix-info is not yet available at the time of this commit. Currently updating the channel and rebuilding base packages. I'll provide additional information if necessary.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31773
