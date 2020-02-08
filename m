From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pysam build fails: cython uses wrong python version
Date: Sat, 08 Feb 2020 18:02:27 +0000
Message-ID: <79548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79548
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

When building `pysam` library it fails on the tests with the following:

```
Executing pipInstallPhase
make: Entering directory '/build/source/tests/pysam_data'
samtools faidx ex1.fa
samtools import ex1.fa.fai ex1.sam.gz ex1.bam
make: *** [Makefile:56: ex1.bam] Segmentation fault (core dumped)
make: *** Deleting file 'ex1.bam'
make: Leaving directory '/build/source/tests/pysam_data'
builder for '/nix/store/w8rdvrvs4c3nixvw5sg8wd4rm2l6n7zr-python3.7-pysam-0.15.3.drv' failed with exit code 2
```

When I see the log files of the build:
 
```
Cython directive 'language_level' not set, using 2 for now (Py2). This will change in a later release!
```
according to SO : 

* https://stackoverflow.com/questions/34603628/how-to-specify-python-3-source-in-cythons-setup-py

It should be enough to add:

```
 compiler_directives={'language_level' : sys.version_info[0]})
```

to the meta hashmap defined in `setup.py`, but I did not get this to work (maybe the hashmap is not able to handle nested objects?).

@unode

could you have a look when you have time? I would like to update truvari and deeptools when this is fixed :-)

**To Reproduce**
run the tests of pysam during build

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.11, NixOS, 19.09.2036.c49da6435f3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.1774.a3070689aef"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: HTSeq, deeptools, cnvkit, pysaml2, truvari, tebreak
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79548
