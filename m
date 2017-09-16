From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ixgbevf: Suspected impurity
Date: Sat, 16 Sep 2017 01:29:16 +0000
Message-ID: <29448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29448
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When building a nixops deployment including a `boot.kernelPatches` entry and dependent packages with nix on Ubuntu, I got this build failure:

```
patching script interpreter paths in /nix/store/zfwsjjlpldmp9ldfi2sz1w1rizw4z5j8-ena-20160629-4.9.38
  INSTALL /run/user/1000/nix-build-ixgbevf-4.0.3-4.9.38.drv-0/ixgbevf-4.0.3/src/ixgbevf.ko
  DEPMOD  4.9.38
make[1]: Leaving directory '/nix/store/bppdvmzixf5ah6fcgqalh1vc1mf3iw38-linux-4.9.38-dev/lib/modules/4.9.38/build'
Running depmod...
depmod: FATAL: could not load /boot/System.map-4.10.0-33-generic: Permission denied
make: *** [Makefile:108: install] Error 1
builder for ‘/nix/store/2by75pkrgbkcaf78a7mcjr5g5ni7v8ss-ixgbevf-4.0.3-4.9.38.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/w49plg2fbbv5705jprjfzibbry6zsw8k-kernel-modules.drv’: 1 dependencies couldn't be built
```

It's trying to do something with `/boot/System.map-4.10.0-33-generic`, which seems like an impurity.

CC @fpletz @edolstra @NeQuissimus because you have commits on [ixgbevf](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/ixgbevf/default.nix).

### Steps to reproduce

Build with a Linux kernel patch (`boot.kernelPatches`); for me that is

```
boot.kernelPatches = [
          { name = "fuse-larger-readdir"; patch = ./0001-WIP-fuse-Use-32-pages-for-fuse_readdir-instead-of-on.patch; }
        ];
```

with that patch being [this commit](https://github.com/nh2/linux/commit/344744faa8a635580717afc46a141b3d6d894f9a).

## Technical details

* System: Ubuntu 16.04
* Nix version: 1.11.14
* Nixpkgs version: ccb5642ccbce41134c677751fe36dd2d88440b41
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29448
