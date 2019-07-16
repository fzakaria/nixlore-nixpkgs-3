From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux kernel versions 4.4 and 4.10 don't build on nixos-unstable Aarch64
Date: Tue, 16 Jul 2019 15:50:07 +0000
Message-ID: <64916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64916
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Builds of linux_4_4 have been failing on Aarch64 for a while.

https://hydra.nixos.org/job/nixpkgs/trunk/linux_4_4.aarch64-linux/all

The error message is while building `arch/arm64/crypto/crc32-arm64.o`.

```
/build/ccg7hcyc.s: Assembler messages:
/build/ccg7hcyc.s:47: Error: selected processor does not support `crc32x w0,w0,x1'
/build/ccg7hcyc.s:56: Error: selected processor does not support `crc32w w0,w0,w1'
/build/ccg7hcyc.s:64: Error: selected processor does not support `crc32h w0,w0,w1'
/build/ccg7hcyc.s:72: Error: selected processor does not support `crc32b w0,w0,w1'
/build/ccg7hcyc.s:113: Error: selected processor does not support `crc32cx w0,w0,x1'
/build/ccg7hcyc.s:122: Error: selected processor does not support `crc32cw w0,w0,w1'
/build/ccg7hcyc.s:130: Error: selected processor does not support `crc32ch w0,w0,w1'
/build/ccg7hcyc.s:138: Error: selected processor does not support `crc32cb w0,w0,w1'
make[3]: *** [../scripts/Makefile.build:278: arch/arm64/crypto/crc32-arm64.o] Error 1
```

This particular build step has extra cflags:
```
CFLAGS_crc32-arm64.o    := -mcpu=generic+crc
```

In d180cb98503d2dc1e51d8c14b4a567e1ed3e996d, the `-march` flag became always provided. The [GCC ARM Options][] section on `-mcpu` says:

> -mcpu=name[+extension…]
> This specifies the name of the target ARM processor. GCC uses this name to derive the name of the target ARM architecture (as if specified by -march) and the ARM processor type for which to tune for performance (as if specified by -mtune). Where this option is used in conjunction with -march or -mtune, those options take precedence over the appropriate part of this option.

[GCC ARM Options]: https://gcc.gnu.org/onlinedocs/gcc/ARM-Options.html

I think the `-march` option here is preventing the `-mcpu` setting from enabling the crc instructions.

If I patch the kernel build, with:

```diff
diff --git a/arch/arm64/crypto/Makefile b/arch/arm64/crypto/Makefile
index abb79b3cfcfe..a0f8d8f9e88a 100644
--- a/arch/arm64/crypto/Makefile
+++ b/arch/arm64/crypto/Makefile
@@ -36,7 +36,7 @@ CFLAGS_aes-glue-ce.o	:= -DUSE_V8_CRYPTO_EXTENSIONS

 obj-$(CONFIG_CRYPTO_CRC32_ARM64) += crc32-arm64.o

-CFLAGS_crc32-arm64.o	:= -mcpu=generic+crc
+CFLAGS_crc32-arm64.o	:= -march=armv8-a+crc

 $(obj)/aes-glue-%.o: $(src)/aes-glue.c FORCE
 	$(call if_changed_rule,cc_o_c)
```

Then it successfully compiles.

### Steps to reproduce

`nix-build channel:nixos-unstable -A linux_4_4` on an Aarch64 system.

## Technical details

 - system: `"aarch64-linux"`
 - host os: `Linux 4.19.45, NixOS, 19.09pre130979.gfedcba (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64916
