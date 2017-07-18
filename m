From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtbase-5.9.0 build failing on Darwin
Date: Tue, 18 Jul 2017 17:45:57 +0000
Message-ID: <27474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27474
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
qtbase-5.6.0 seems fine on Darwin, but 5.9.0 [always fails](https://hydra.nixos.org/job/nixpkgs/trunk/qt5.qtbase.x86_64-darwin).


### Steps to reproduce
nix-shell -p qt5.qtbase

## Technical details
Fails with 
```
Prior to reconfiguration, make sure you remove any leftovers from
the previous build.

/private/tmp/nix-build-qtbase-5.9.0.drv-0/qtbase-opensource-src-5.9.0/mkspecs/features/mac/default_post.prf:26: Missing closing brace(s).
building
make flags: SHELL=/nix/store/12qf1944cjxm9nbv0qv805zjdsqczv10-bash-4.4-p12/bin/bash    
cd src/ && ( test -e Makefile || /private/tmp/nix-build-qtbase-5.9.0.drv-0/qtbase-opensource-src-5.9.0/bin/qmake -o Makefile /private/tmp/nix-build-qtbase-5.9.0.drv-0/qtbase-opensource-src-5.9.0/src/src.pro ) && make -f Makefile 
/private/tmp/nix-build-qtbase-5.9.0.drv-0/qtbase-opensource-src-5.9.0/mkspecs/features/mac/default_post.prf:26: Missing closing brace(s).
Project ERROR: Unknown module(s) in QT: core gui
make: *** [Makefile:50: sub-src-make_first] Error 3

builder for ‘/nix/store/p01v4ldlf4b31h57jwzggcqz30z3nl2a-qtbase-5.9.0.drv’ failed with exit code 2
```
Cause of https://github.com/NixOS/nixpkgs/issues/27268
* System: (MacOS Sierra)
* Nix version: (1.11.12)
* Nixpkgs version: ("17.09pre110532.50831d543d")
* Sandboxing enabled: (true)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27474
