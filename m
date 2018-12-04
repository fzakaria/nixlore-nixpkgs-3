From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross-compiling redis with armv7l-unknown-linux-gnueabi fails
Date: Tue, 04 Dec 2018 19:19:01 +0000
Message-ID: <51517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51517
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```console
sean@kodenine ~/d/nixbmc> cat default.nix
with import <nixpkgs> {
  crossSystem.config = "armv7l-unknown-linux-gnueabi";
};

callPackage <nixpkgs/nixos/lib/make-squashfs.nix> {
  storeContents = [ redis busybox ];
}

sean@kodenine ~/d/nixbmc> nix build
builder for '/nix/store/zhc824aq2hvgqa54l7mzirv9n1zqdlc5-redis-5.0.1-armv7l-unknown-linux-gnueabi.drv' failed with exit code 2; last 10 log lines:
  make[1]: [Makefile:184: persist-settings] Error 2 (ignored)
      CC adlist.o
  In file included from adlist.c:34:0:
  zmalloc.h:50:10: fatal error: jemalloc/jemalloc.h: No such file or directory
   #include <jemalloc/jemalloc.h>
            ^~~~~~~~~~~~~~~~~~~~~
  compilation terminated.
  make[1]: *** [Makefile:232: adlist.o] Error 1
  make[1]: Leaving directory '/build/redis-5.0.1/src'
  make: *** [Makefile:6: all] Error 2
cannot build derivation '/nix/store/prsxb48b7lk947cnrg95fldxpd97m84h-closure-info-armv7l-unknown-linux-gnueabi.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/simacjs7x1iw02dy3508386vv0wq2hgn-squashfs.img-armv7l-unknown-linux-gnueabi.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/simacjs7x1iw02dy3508386vv0wq2hgn-squashfs.img-armv7l-unknown-linux-gnueabi.drv' failed
```
### Steps to reproduce

See above `default.nix`.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.79, NixOS, 18.09.1381.c1427bf45ff (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1381.c1427bf45ff"`
 - channels(sean): `"nixpkgs-19.03pre159550.5ba0796bf2a, vertiv"`
 - nixpkgs: `/home/sean/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51517
