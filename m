From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libbsd 0.8.2 and 0.8.3 fail on darwin
Date: Fri, 03 Mar 2017 07:24:07 +0000
Message-ID: <23434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23434
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

libbsd versions 0.8.2 and 0.8.3 fail on darwin as reported by @jwiegley:
```
building path(s) ‘/nix/store/v21fb8laviynla5mm7nivhyy7zjffrz7-libbsd-0.8.2’
unpacking sources
unpacking source archive /nix/store/gf84gw8r46pyg016mjvaavh71ks4wpik-libbsd-0.8.2.tar.xz
source root is libbsd-0.8.2
...
  CC       arc4random.lo
In file included from arc4random.c:31:
In file included from ../include/bsd/stdlib.h:37:
../include/bsd/libutil.h:42:10: fatal error: 'features.h' file not found
#include <features.h>
         ^
1 error generated.
make[2]: *** [Makefile:627: arc4random.lo] Error 1
```
### Steps to reproduce

Without a mac, I cannot reproduce it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23434
