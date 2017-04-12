From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dropbear: fails build with enableStatic=true
Date: Wed, 12 Apr 2017 09:47:07 +0000
Message-ID: <24839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24839
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description/Steps to reproduce
```
$ nix-build -K -E "with import <nixos> {}; dropbear.override { enableStatic=true;}"
these derivations will be built:
  /nix/store/6fa8v5zcw67wf7r1wy7b2hg28s04gh5g-dropbear-2016.74.drv
building path(s) ‘/nix/store/r5in3x1a5qkhwalgj443xhxnf84icbic-dropbear-2016.74’
unpacking sources
unpacking source archive /nix/store/230sv2mqg9vd3q4kvzwkx0k36md8rml4-dropbear-2016.74.tar.bz2
source root is dropbear-2016.74
setting SOURCE_DATE_EPOCH to timestamp 1469114230 of file dropbear-2016.74/configure
patching sources
applying patch /nix/store/pgkymys1b4in4d8qh3zsr8sx2h05j247-pass-path.patch
patching file svr-chansession.c
configuring
configure flags: --prefix=/nix/store/r5in3x1a5qkhwalgj443xhxnf84icbic-dropbear-2016.74 LDFLAGS=-static 
checking for gcc... gcc
checking whether the C compiler works... no
configure: error: in `/tmp/nix-build-dropbear-2016.74.drv-4/dropbear-2016.74':
configure: error: C compiler cannot create executables
See `config.log' for more details
note: keeping build directory ‘/tmp/nix-build-dropbear-2016.74.drv-4’
builder for ‘/nix/store/6fa8v5zcw67wf7r1wy7b2hg28s04gh5g-dropbear-2016.74.drv’ failed with exit code 77
error: build of ‘/nix/store/6fa8v5zcw67wf7r1wy7b2hg28s04gh5g-dropbear-2016.74.drv’ failed
```
[dropbear.config.log.txt](https://github.com/NixOS/nixpkgs/files/916097/dropbear.config.log.txt)

## Technical details
* System: 17.03.917.12a39478fd (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.09pre105314.7701cbca6b"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24839
