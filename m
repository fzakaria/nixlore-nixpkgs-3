From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Copperhead 4.12 does not build
Date: Tue, 04 Jul 2017 22:28:19 +0000
Message-ID: <27127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27127
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This build fails with
```
  CC [M]  fs/ubifs/lprops.o
In file included from /tmp/nix-build-linux-4.12-a.drv-0/linux-hardened-4.12.a-src/include/linux/elf.h:4:0,
                 from /tmp/nix-build-linux-4.12-a.drv-0/linux-hardened-4.12.a-src/include/linux/module.h:15,
                 from /tmp/nix-build-linux-4.12-a.drv-0/linux-hardened-4.12.a-src/fs/binfmt_elf.c:12:
/tmp/nix-build-linux-4.12-a.drv-0/linux-hardened-4.12.a-src/fs/binfmt_elf.c: In function 'randomize_stack_top':
/tmp/nix-build-linux-4.12-a.drv-0/linux-hardened-4.12.a-src/arch/x86/include/asm/elf.h:326:56: error: 'mmap_rnd_compat_bits' undeclared (first use in this function)
 #define __STACK_RND_MASK(is32bit) ((is32bit) ? (1UL << mmap_rnd_compat_bits) - 1 : (1UL << mmap_rnd_bits) - 1)
                                                        ^
/tmp/nix-build-linux-4.12-a.drv-0/linux-hardened-4.12.a-src/arch/x86/include/asm/elf.h:327:24: note: in expansion of macro '__STACK_RND_MASK'
 #define STACK_RND_MASK __STACK_RND_MASK(mmap_is_ia32())
                        ^
/tmp/nix-build-linux-4.12-a.drv-0/linux-hardened-4.12.a-src/fs/binfmt_elf.c:672:22: note: in expansion of macro 'STACK_RND_MASK'
   random_variable &= STACK_RND_MASK;
                      ^
/tmp/nix-build-linux-4.12-a.drv-0/linux-hardened-4.12.a-src/arch/x86/include/asm/elf.h:326:56: note: each undeclared identifier is reported only once for each function it appears in
 #define __STACK_RND_MASK(is32bit) ((is32bit) ? (1UL << mmap_rnd_compat_bits) - 1 : (1UL << mmap_rnd_bits) - 1)
                                                        ^
/tmp/nix-build-linux-4.12-a.drv-0/linux-hardened-4.12.a-src/arch/x86/include/asm/elf.h:327:24: note: in expansion of macro '__STACK_RND_MASK'
 #define STACK_RND_MASK __STACK_RND_MASK(mmap_is_ia32())
                        ^
/tmp/nix-build-linux-4.12-a.drv-0/linux-hardened-4.12.a-src/fs/binfmt_elf.c:672:22: note: in expansion of macro 'STACK_RND_MASK'
   random_variable &= STACK_RND_MASK;
                      ^
  CC [M]  fs/xfs/libxfs/xfs_attr_remote.o
make[2]: *** [/tmp/nix-build-linux-4.12-a.drv-0/linux-hardened-4.12.a-src/scripts/Makefile.build:302: fs/binfmt_elf.o] Error 1
```
I am currently investigating, just creating the issue for tracking purposes.
I believe Copperhead/linux-hardened@89aae326916d6a73b3168b6567e2190b54f425c0 may be the solution.
Currently building that revision, will come back once it is confirmed building.

### Steps to reproduce
`nix-build -A linux_hardened_copperhead`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27127
