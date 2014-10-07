From: "Eternity-Yarr" <Eternity-Yarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-3.4 fails on NixOps deployed Hetzner machine
Date: Tue, 07 Oct 2014 10:28:36 +0000
Message-ID: <1830.c58164933@nixpkgs.nixlore.dev>
In-Reply-To: <1830@nixpkgs.nixlore.dev>
References: <1830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1830#issuecomment-58164933
X-GitHub-Login: Eternity-Yarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

verbose output from linker

```
$ clang -Wl,--verbose hello.c 
GNU ld (GNU Binutils) 2.23.1
  Supported emulations:
   elf_x86_64
   elf32_x86_64
   elf_i386
   i386linux
   elf_l1om
   elf_k1om
using internal linker script:
==================================================
/* Script for -z combreloc: combine and sort reloc sections */
OUTPUT_FORMAT("elf64-x86-64", "elf64-x86-64",
          "elf64-x86-64")
OUTPUT_ARCH(i386:x86-64)
ENTRY(_start)
SEARCH_DIR("/nix/store/ngsbygsjzv0fbj1543306l0a48qqy1vs-binutils-2.23.1/x86_64-unknown-linux-gnu/lib64"); SEARCH_DIR("/nix/store/ngsbygsjzv0fbj1543306l0a48qqy1vs-binutils-2.23.1/lib64"); SEARCH_DIR("/nix/store/ngsbygsjzv0fbj1543306l0a48qqy1vs-binutils-2.23.1/x86_64-unknown-linux-gnu/lib"); SEARCH_DIR("/nix/store/ngsbygsjzv0fbj1543306l0a48qqy1vs-binutils-2.23.1/lib");
[--- cut ---]
==================================================
attempt to open crt1.o failed
/nix/store/ngsbygsjzv0fbj1543306l0a48qqy1vs-binutils-2.23.1/bin/ld: cannot find crt1.o: No such file or directory
attempt to open crti.o failed
/nix/store/ngsbygsjzv0fbj1543306l0a48qqy1vs-binutils-2.23.1/bin/ld: cannot find crti.o: No such file or directory
attempt to open /nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3/crtbegin.o succeeded
/nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3/crtbegin.o
attempt to open /tmp/hello-3d7097.o succeeded
/tmp/hello-3d7097.o
attempt to open /nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3/libgcc.so failed
attempt to open /nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3/libgcc.a succeeded
attempt to open /nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3/libgcc_s.so failed
attempt to open /nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3/libgcc_s.a failed
attempt to open /nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3/../../../../lib64/libgcc_s.so succeeded
-lgcc_s (/nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3/../../../../lib64/libgcc_s.so)
attempt to open /nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3/libc.so failed
attempt to open /nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3/libc.a failed
attempt to open /nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3/../../../../lib64/libc.so failed
attempt to open /nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3/../../../../lib64/libc.a failed
attempt to open /nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3/../../../libc.so failed
attempt to open /nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/lib64/gcc/x86_64-unknown-linux-gnu/4.8.3/../../../libc.a failed
attempt to open /nix/store/ywxpkmy9kagcsvbjjhi46pr4xwpd6sfm-glibc-2.19/lib/libc.so succeeded
opened script file /nix/store/ywxpkmy9kagcsvbjjhi46pr4xwpd6sfm-glibc-2.19/lib/libc.so
opened script file /nix/store/ywxpkmy9kagcsvbjjhi46pr4xwpd6sfm-glibc-2.19/lib/libc.so
attempt to open /nix/store/ywxpkmy9kagcsvbjjhi46pr4xwpd6sfm-glibc-2.19/lib/libc.so.6 succeeded
/nix/store/ywxpkmy9kagcsvbjjhi46pr4xwpd6sfm-glibc-2.19/lib/libc.so.6
attempt to open /nix/store/ywxpkmy9kagcsvbjjhi46pr4xwpd6sfm-glibc-2.19/lib/libc_nonshared.a succeeded
attempt to open /nix/store/ywxpkmy9kagcsvbjjhi46pr4xwpd6sfm-glibc-2.19/lib/ld-linux-x86-64.so.2 succeeded
/nix/store/ywxpkmy9kagcsvbjjhi46pr4xwpd6sfm-glibc-2.19/lib/ld-linux-x86-64.so.2
clang-3.4: error: linker command failed with exit code 1 (use -v to see invocation)
```
