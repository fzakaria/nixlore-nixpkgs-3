From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfsprogs doesn't cross compile
Date: Tue, 27 Nov 2018 18:20:45 +0000
Message-ID: <51131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51131
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
 9504 config.status: creating include/platform_defs.h
 9505 config.status: executing libtool commands
 9506 building
 9507 build flags: -j8 -l8 SHELL=/nix/store/06vmwfva8phjx2s8a53xvq0p062kyqsf-bash-4.4-p23/bin/bash
 9508    [HEADERS] include
 9509    [HEADERS] libxfs
 9510 Building include
 9511     [LN]     disk
 9512 make[1]: Nothing to be done for 'include'.
 9513 Building libxfs
 9514     [CC]     gen_crc32table
 9515 /nix/store/06vmwfva8phjx2s8a53xvq0p062kyqsf-bash-4.4-p23/bin/bash: g: command not found
 9516 make[2]: [Makefile:127: crc32table.h] Error 127 (ignored)
 9517     [GENERATE] crc32table.h
 9518 /nix/store/06vmwfva8phjx2s8a53xvq0p062kyqsf-bash-4.4-p23/bin/bash: ./gen_crc32table: No such file or directory
 9519 make[2]: *** No rule to make target 'crc32table.h', needed by 'crc32selftest'.  Stop.
 9520     [TEST]    CRC32
 9521     [CC]     cache.lo
 9522     [CC]     crc32.lo
 9523     [CC]     defer_item.lo
 9524 /nix/store/06vmwfva8phjx2s8a53xvq0p062kyqsf-bash-4.4-p23/bin/bash: g: command not found
 9525 make[2]: [Makefile:138: crc32selftest] Error 127 (ignored)
 9526     [CC]     init.lo
 9527 /nix/store/06vmwfva8phjx2s8a53xvq0p062kyqsf-bash-4.4-p23/bin/bash: ./crc32selftest: No such file or directory
 9528     [CC]     kmem.lo
 9529     [CC]     logitem.lo
 9530 make[2]: *** [Makefile:139: crc32selftest] Error 127
 9531 make[2]: *** Waiting for unfinished jobs....
 9532     [CC]     list_sort.lo
 9533 crc32.c: In function 'crc32_le':
 9534 crc32.c:191:24: error: 'crc32table_le' undeclared (first use in this function); did you mean 'crc32_le'?
 9535     (const u32 (*)[256])crc32table_le, CRCPOLY_LE);
 9536                         ^~~~~~~~~~~~~
 9537                         crc32_le
 9538 crc32.c:191:24: note: each undeclared identifier is reported only once for each function it appears in
 9539 crc32.c: In function 'crc32c_le':
 9540 crc32.c:196:24: error: 'crc32ctable_le' undeclared (first use in this function); did you mean 'crc32c_le'?
 9541     (const u32 (*)[256])crc32ctable_le, CRC32C_POLY_LE);
 9542                         ^~~~~~~~~~~~~~
 9543                         crc32c_le
 9544 crc32.c: In function 'crc32_le':
 9545 crc32.c:192:1: warning: control reaches end of non-void function [-Wreturn-type]
 9546  }
 9547  ^
 9548 crc32.c: In function 'crc32c_le':
 9549 crc32.c:197:1: warning: control reaches end of non-void function [-Wreturn-type]
 9550  }
 9551  ^
 9552 make[2]: *** [../include/buildrules:56: crc32.lo] Error 1
 9553 make[1]: *** [include/buildrules:36: libxfs] Error 2
 9554 make: *** [Makefile:76: default] Error 2
 9555 builder for '/nix/store/c304y5wjmvdz87lbcj49bizzfx5r1ja2-xfsprogs-4.14.0-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 2
 9556 error: build of '/nix/store/c304y5wjmvdz87lbcj49bizzfx5r1ja2-xfsprogs-4.14.0-armv7l-unknown-linux-gnueabihf.drv' failed
 9557 
```
### Steps to reproduce
```
  9996 [void@fermat:~/pi]$ cat ./xfsprogs.sh
  9997 #!/bin/sh
  9998 nix-build -I nixpkgs=/home/void/nixpkgs -E 'let t1 = import <nixpkgs> {}; in let pkgs = import <nixpkgs> { crossSystem = t1.lib.systems.examples.armv7l-hf-multiplatform // { system = "armv7l-linux"; }; }; in pkgs.xfsprogs ' --show-\
       trace
  9999 
```
Strange.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51131
