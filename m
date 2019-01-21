From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtk{2,3}-x11 fails to build on Darwin
Date: Mon, 21 Jan 2019 14:52:39 +0000
Message-ID: <54424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54424
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

gtk+-2.24.32 fails to build on Darwin with the following error message:
```
gdkapplaunchcontext-x11.c:29:10: fatal error: 'gio/gdesktopappinfo.h' file not found
#include <gio/gdesktopappinfo.h>
         ^~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[4]: *** [Makefile:843: gdkapplaunchcontext-x11.lo] Error 1
[...]
builder for '/nix/store/zikf8wwzs8q5rdgydkr31qjlnsgy8wnf-gtk+-2.24.32.drv' failed with exit code 2
```
### Steps to reproduce
```
nix-build -A gtk2-x11
```
## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2`
 - channels(smaret): `"nixos-19.03pre161883.e85c1f58680, nixpkgs-19.03pre160749.3a393eecafb"`
 - nixpkgs: `/nix/store/ky1klzpsz7dx098rv7j5zahnkhdlicfq-master.tar.gz`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54424
