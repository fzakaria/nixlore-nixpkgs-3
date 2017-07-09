From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing python3.6-PyQt-5.8.1 fails on Darwin
Date: Sun, 09 Jul 2017 23:21:26 +0000
Message-ID: <27268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27268
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Build error:
```
...

/private/tmp/nix-build-qtbase-5.9.0.drv-0/qtbase-opensource-src-5.9.0/mkspecs/features/mac/default_post.prf:26: Missing closing brace(s).
building
make flags: SHELL=/nix/store/ya2d87pibq04jwymyfvggl020wf4148k-bash-4.4-p12/bin/bash
cd src/ && ( test -e Makefile || /private/tmp/nix-build-qtbase-5.9.0.drv-0/qtbase-opensource-src-5.9.0/bin/qmake -o Makefile /private/tmp/nix-build-qtbase-5.9.0.drv-0/qtbase-opensource-src-5.9.0/src/src.pro ) && make -f Makefile
/private/tmp/nix-build-qtbase-5.9.0.drv-0/qtbase-opensource-src-5.9.0/mkspecs/features/mac/default_post.prf:26: Missing closing brace(s).
Project ERROR: Unknown module(s) in QT: core gui
make: *** [Makefile:50: sub-src-make_first] Error 3
builder for ‘/nix/store/l8vg4ga00x87rjp76d7b374hrjblhbha-qtbase-5.9.0.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/hydk6rj7cj691gackbzvp483bymn8kdp-python3.6-PyQt-5.8.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/hydk6rj7cj691gackbzvp483bymn8kdp-python3.6-PyQt-5.8.1.drv’ failed
```
### Steps to reproduce
```
nix-env -f '<nixpkgs>' -iA python36Packages.pyqt5
```
## Technical details

* System: macOS Sierra
* Nix version: 1.11.11
* Nixpkgs version: 17.09pre-git
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27268
