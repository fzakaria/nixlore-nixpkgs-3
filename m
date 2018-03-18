From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.pyslurm compilation fails on master (and older)
Date: Sun, 18 Mar 2018 04:55:38 +0000
Message-ID: <37294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37294
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am trying to make a nox-review succeed on a slightly old checkout of master but for some reason it triggers the compilation of pyslurm which fails. I 've tried on latest master and the error persists; nix-build -A pythonPackages.pyslurm gives:                                                                                                            
```
these derivations will be built:
  /nix/store/nz722nxxn86xhzzyvfnx7j77crjk8r50-python2.7-pyslurm-20171102.drv
building '/nix/store/nz722nxxn86xhzzyvfnx7j77crjk8r50-python2.7-pyslurm-20171102.drv'...
unpacking sources
unpacking source archive /nix/store/a1ba8sy4fpq4bnpg1hq92p0bcq2hy5q9-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test-topology.py
patching sources
configuring
building
INFO:root:Info:
INFO:root:Info: Building PySlurm (17.02.0)
INFO:root:Info: ------------------------------
INFO:root:Info:
INFO:root:Info: Cython version 0.27.3 installed

INFO:root:Info: Clean - checking for objects to clean
INFO:root:Info: Clean - completed
INFO:root:Info: Build - Detected Slurm include file version - 0x110b03 (17.11.03)
ERROR:root:Fatal: Build - Incorrect slurm version detected, require Slurm-17.02.00 to slurm-17.02.09
note: keeping build directory '/tmp/nix-build-python2.7-pyslurm-20171102.drv-3'
builder for '/nix/store/nz722nxxn86xhzzyvfnx7j77crjk8r50-python2.7-pyslurm-20171102.drv' failed with exit code 1
error: build of '/nix/store/nz722nxxn86xhzzyvfnx7j77crjk8r50-python2.7-pyslurm-20171102.drv' failed
```

For now I commented out the derivation but @veprbl could you fix it please ? I think  you can also get rid of the  `name = pname + "-" + version;`



## Technical details

fails on current master in sandboxed mode :  453a60ed9556f4cbbd1d3868419abd0a6c35992b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37294
