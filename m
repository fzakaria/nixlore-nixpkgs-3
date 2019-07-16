From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.capstone: 3.0.4 -> 3.0.5
Date: Tue, 16 Jul 2019 18:10:47 +0000
Message-ID: <64930.c511926368@nixpkgs.nixlore.dev>
In-Reply-To: <64930@nixpkgs.nixlore.dev>
References: <64930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64930#issuecomment-511926368
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the [Nixpkgs Contributors Guide](https://nixos.org/nixpkgs/manual/#submitting-changes-tested-compilation) propose another command to test the compilation of packages depending on the changes than the one in the PR template:
```
nix-shell -p nox --run "nox-review pr 64930"
VS
nix-shell -p nix-review --run "nix-review wip"
```
  The former one gives me the following error.
```
these derivations will be built:
  /nix/store/w2zqlsd8kwlpv0nbn30zvq7czrclpnai-python2.7-capstone-3.0.5.post1.drv
  /nix/store/7rhlv137jw1iry4g5997qig4zkpb7y76-python2.7-ROPGadget-5.4.drv
  /nix/store/0q1567qkngldrsvm2yrq2l1gvi9hli3l-python2.7-pwntools-3.12.0.drv
  /nix/store/ghbi23wjv6qxflwqdjd4v8lzl058wfcx-python2.7-filebytes-0.9.20.drv
  /nix/store/206rh39s3fai92n7mqnhaglr0cl59mlz-ropper-1.12.1.drv
  /nix/store/yaj6jnzmhnp65kbbd93853mzkvlnq02k-python3.7-capstone-3.0.5.post1.drv
  /nix/store/l0cj2k5ir73r8cwm0q9lf65nby96szmm-python3.7-ROPGadget-5.4.drv
  /nix/store/pi6s5jq83l74s2mhid8d79bfhli1zna2-ropper-1.12.1.drv
  /nix/store/v5afqybqy5iav9ip416nx23hiksz777l-pwndbg-2019.01.25.drv
building '/nix/store/w2zqlsd8kwlpv0nbn30zvq7czrclpnai-python2.7-capstone-3.0.5.post1.drv'...
building '/nix/store/yaj6jnzmhnp65kbbd93853mzkvlnq02k-python3.7-capstone-3.0.5.post1.drv'...
building '/nix/store/ghbi23wjv6qxflwqdjd4v8lzl058wfcx-python2.7-filebytes-0.9.20.drv'...
unpacking sources
unpacking source archive /nix/store/ni49ql51av3igv00aydd6ic1xyiy2f1w-capstone-3.0.5.post1.tar.gz
unpacking sources
unpacking source archive /nix/store/ni49ql51av3igv00aydd6ic1xyiy2f1w-capstone-3.0.5.post1.tar.gz
unpacking sources
unpacking source archive /nix/store/gii4liab875vm4hknd60liw8i5558va1-filebytes-0.9.20.tar.gz
source root is filebytes-0.9.20
setting SOURCE_DATE_EPOCH to timestamp 1554497721 of file filebytes-0.9.20/setup.cfg
patching sources
configuring
building
source root is capstone-3.0.5.post1
setting SOURCE_DATE_EPOCH to timestamp 1537994740 of file capstone-3.0.5.post1/src/pkgconfig.mk
patching sources
applying patch /nix/store/jvzqbfqbz88bwg4wib1y30qzr3x34iaj-23fe9f36622573c747e2bab6119ff245437bf276.patch
patching file setup.py
Hunk #1 succeeded at 146 with fuzz 2 (offset 113 lines).
patching script interpreter paths in src/make.sh
source root is capstone-3.0.5.post1
src/make.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xfghy8ixrhz3kyy6p724iv3cxji088dx-bash-4.4-p23/bin/bash"
setting SOURCE_DATE_EPOCH to timestamp 1537994740 of file capstone-3.0.5.post1/src/pkgconfig.mk
patching sources
applying patch /nix/store/jvzqbfqbz88bwg4wib1y30qzr3x34iaj-23fe9f36622573c747e2bab6119ff245437bf276.patch
patching file setup.py
Hunk #1 succeeded at 146 with fuzz 2 (offset 113 lines).
patching script interpreter paths in src/make.sh
configuring
building
src/make.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xfghy8ixrhz3kyy6p724iv3cxji088dx-bash-4.4-p23/bin/bash"
configuring
building
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 3, in <module>
    from pathlib import Path
ImportError: No module named pathlib
builder for '/nix/store/ghbi23wjv6qxflwqdjd4v8lzl058wfcx-python2.7-filebytes-0.9.20.drv' failed with exit code 1
cannot build derivation '/nix/store/206rh39s3fai92n7mqnhaglr0cl59mlz-ropper-1.12.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0q1567qkngldrsvm2yrq2l1gvi9hli3l-python2.7-pwntools-3.12.0.drv', '/nix/store/206rh39s3fai92n7mqnhaglr0cl59mlz-ropper-1.12.1.drv', '/nix/store/7rhlv137jw1iry4g5997qig4zkpb7y76-python2.7-ROPGadget-5.4.drv', '/nix/store/l0cj2k5ir73r8cwm0q9lf65nby96szmm-python3.7-ROPGadget-5.4.drv', '/nix/store/pi6s5jq83l74s2mhid8d79bfhli1zna2-ropper-1.12.1.drv', '/nix/store/v5afqybqy5iav9ip416nx23hiksz777l-pwndbg-2019.01.25.drv', '/nix/store/w2zqlsd8kwlpv0nbn30zvq7czrclpnai-python2.7-capstone-3.0.5.post1.drv', '/nix/store/yaj6jnzmhnp65kbbd93853mzkvlnq02k-python3.7-capstone-3.0.5.post1.drv' failed
The invocation of "nix-build -A python27Packages.pwntools -A python37Packages.capstone -A python27Packages.ropper -A pwndbg -A python27Packages.ROPGadget -A python37Packages.ropper -A python37Packages.ROPGadget -A python27Packages.capstone /home/pamplemousse/.nox/nixpkgs" failed
```
Investigating :)
