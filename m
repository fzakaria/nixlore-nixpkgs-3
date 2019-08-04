From: "zaoqi" <zaoqi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: macOS: `python38` beta build failed
Date: Sun, 04 Aug 2019 10:28:41 +0000
Message-ID: <65927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65927
X-GitHub-Login: zaoqi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

```
warning: there are multiple derivations named 'python3-3.8.0b2'; using the first one
installing 'python3-3.8.0b2'
these derivations will be built:
  /nix/store/s5axjrkbrq91fac6gg3y6g917v1579d9-python3-3.8.0b2.drv
building '/nix/store/s5axjrkbrq91fac6gg3y6g917v1579d9-python3-3.8.0b2.drv'...
unpacking sources
unpacking source archive /nix/store/q3n3agifb1n9yrz0hrqa3ngw594g1rgs-Python-3.8.0b2.tar.xz
source root is Python-3.8.0b2
setting SOURCE_DATE_EPOCH to timestamp 1562241176 of file Python-3.8.0b2/Misc/NEWS
patching sources
applying patch /nix/store/gd8ycd6j3qhcq1qccaqz68zdq5l4c2wf-no-ldconfig.patch
patching file Lib/ctypes/util.py
applying patch /nix/store/9kwzs3pplms8sijf55sdryypzvic4x1s-python-3.x-distutils-C++.patch
patching file Lib/_osx_support.py
patching file Lib/distutils/cygwinccompiler.py
patching file Lib/distutils/sysconfig.py
Hunk #1 FAILED at 170.
Hunk #2 FAILED at 187.
Hunk #3 succeeded at 225 (offset 17 lines).
2 out of 3 hunks FAILED -- saving rejects to file Lib/distutils/sysconfig.py.rej
patching file Lib/distutils/unixccompiler.py
Hunk #3 FAILED at 183.
1 out of 3 hunks FAILED -- saving rejects to file Lib/distutils/unixccompiler.py.rej
patching file Makefile.pre.in
Hunk #1 succeeded at 601 (offset 17 lines).
builder for '/nix/store/s5axjrkbrq91fac6gg3y6g917v1579d9-python3-3.8.0b2.drv' failed with exit code 1
error: build of '/nix/store/s5axjrkbrq91fac6gg3y6g917v1579d9-python3-3.8.0b2.drv' failed
```

**To Reproduce**
Steps to reproduce the behavior:
1. `$ nix-env -i python3`
2. ...
3. ...

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m
[2 copied (0.0 MiB), 0.0 MiB DL]
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(libre): `"nixpkgs-19.09pre186574.88d9f776091"`
 - nixpkgs: `/Users/libre/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65927
