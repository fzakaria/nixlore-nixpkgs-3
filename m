From: "vbmithr" <vbmithr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gccCrossStageFinal broken on ARM
Date: Sat, 24 May 2014 21:57:46 +0000
Message-ID: <2739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2739
X-GitHub-Login: vbmithr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[pbuilding /nix/store/b35find3582ighmcs4hwd08hnw2ppr8d-glibc-2.19-arm-unknown-linux-gnueabi
[punpacking sources
[3punpacking source archive /nix/store/mnvgs50c4fly4cy9n9krmmfvbkgpdif3-glibc-2.19.tar.gz
[qsource root is glibc-2.19
[q[ppatching sources
[3papplying patch /nix/store/r0rc2prwi70hgw4jray5a8sd41fhvjm7-rpcgen-path.patch
patching file sunrpc/rpc_main.c
[q[3papplying patch /nix/store/mq4ggs0xv1nb4hi4pl8clzlgfpmp450n-nix-locale-archive.patch
patching file locale/loadarchive.c
Hunk #1 succeeded at 124 (offset 1 line).
Hunk #2 succeeded at 222 (offset 1 line).
Hunk #3 succeeded at 417 (offset 5 lines).
patching file locale/programs/locale.c
Hunk #1 succeeded at 629 (offset 1 line).
Hunk #2 succeeded at 656 (offset 1 line).
patching file locale/programs/locarchive.c
Hunk #1 succeeded at 553 (offset 44 lines).
Hunk #2 succeeded at 592 with fuzz 1 (offset 50 lines).
[q[3papplying patch /nix/store/dwb8sx7frwmdvf1rcw3hz0g8ip315mwp-dont-use-system-ld-so-cache.patch
patching file elf/ldconfig.c
Hunk #1 succeeded at 51 (offset 1 line).
patching file elf/Makefile
Hunk #1 succeeded at 416 (offset 1 line).
patching file sysdeps/generic/dl-cache.h
[q[3papplying patch /nix/store/z8syr15fy8ghkh93c3my26y87bwr48l7-dont-use-system-ld-so-preload.patch
patching file elf/rtld.c
Hunk #1 succeeded at 1642 (offset 3 lines).
[q[3papplying patch /nix/store/29g1iy1lyc1qgg5mjjjlbjz5z2gzv384-glibc-crypt-blowfish.patch
patching file crypt/crypt_blowfish.c
patching file crypt/crypt-entry.c
patching file crypt/Makefile
[q[3papplying patch /nix/store/za0pg7fmysrcwrqcal26fnmzw6vycgdn-fix_path_attribute_in_getconf.patch
patching file sysdeps/unix/confstr.h
[q[3papplying patch /nix/store/8qcqlfwxh7h6pl8928vscqz76rm30v0p-fix-math.patch
patching file math/auto-libm-test-in
Hunk #1 succeeded at 474 (offset -120 lines).
Hunk #2 succeeded at 1374 (offset -375 lines).
patching file math/auto-libm-test-out
Hunk #1 succeeded at 47298 (offset -27148 lines).
Hunk #2 succeeded at 115583 (offset -42230 lines).
patching file sysdeps/ieee754/dbl-64/s_sin.c
patching file sysdeps/x86_64/fpu/libm-test-ulps
Hunk #1 succeeded at 7356 (offset -3544 lines).
Hunk #2 succeeded at 7590 (offset -3544 lines).
Hunk #3 succeeded at 7725 (offset -3544 lines).
Hunk #4 succeeded at 11578 (offset -3599 lines).
Hunk #5 succeeded at 11819 (offset -3599 lines).
Hunk #6 succeeded at 11971 (offset -3599 lines).
[q[q[pconfiguring
configure flags: --disable-static --prefix=/nix/store/b35find3582ighmcs4hwd08hnw2ppr8d-glibc-2.19-arm-unknown-linux-gnueabi -C --enable-add-ons --enable-obsolete-rpc --sysconfdir=/etc --localedir=/var/run/current-system/sw/lib/locale libc_cv_ssp=no --with-headers=/nix/store/2s5ddfrsjaq3s1460dviv1bd21qrcmxn-linux-headers-3.14.1/include --disable-profile --with-tls --with-fp --build=x86_64-linux --host=arm-unknown-linux-gnueabi 
configure: loading cache config.cache
checking build system type... x86_64-pc-linux-gnu
checking host system type... arm-unknown-linux-gnueabi
checking for arm-unknown-linux-gnueabi-gcc... arm-unknown-linux-gnueabi-gcc
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether arm-unknown-linux-gnueabi-gcc accepts -g... yes
checking for gcc... gcc
checking for arm-unknown-linux-gnueabi-g++... no
checking for arm-unknown-linux-gnueabi-c++... no
checking for arm-unknown-linux-gnueabi-gpp... no
checking for arm-unknown-linux-gnueabi-aCC... no
checking for arm-unknown-linux-gnueabi-CC... no
checking for arm-unknown-linux-gnueabi-cxx... no
checking for arm-unknown-linux-gnueabi-cc++... no
checking for arm-unknown-linux-gnueabi-cl.exe... no
checking for arm-unknown-linux-gnueabi-FCC... no
checking for arm-unknown-linux-gnueabi-KCC... no
checking for arm-unknown-linux-gnueabi-RCC... no
checking for arm-unknown-linux-gnueabi-xlC_r... no
checking for arm-unknown-linux-gnueabi-xlC... no
checking for g++... g++
configure: WARNING: using cross tools not prefixed with host triplet
checking whether we are using the GNU C++ compiler... yes
checking whether g++ accepts -g... yes
checking for arm-unknown-linux-gnueabi-readelf... arm-unknown-linux-gnueabi-readelf
checking for sysdeps preconfigure fragments... powerpc x86_64 
configure: running configure fragment for add-on libidn
configure: running configure fragment for add-on nptl
checking add-on ports for preconfigure fragments... aarch64 alpha am33 arm configure: Found compiler is configured for armv7
hppa ia64 m68k microblaze mips tile 
checking for assembler and linker STT_GNU_IFUNC support... no
checking whether .text pseudo-op must be used... yes
checking sysdep dirs... ports/sysdeps/unix/sysv/linux/arm/nptl ports/sysdeps/unix/sysv/linux/arm nptl/sysdeps/unix/sysv/linux nptl/sysdeps/pthread sysdeps/pthread ports/sysdeps/unix/sysv/linux sysdeps/unix/sysv/linux sysdeps/gnu sysdeps/unix/inet nptl/sysdeps/unix/sysv ports/sysdeps/unix/sysv sysdeps/unix/sysv ports/sysdeps/unix/arm nptl/sysdeps/unix ports/sysdeps/unix sysdeps/unix sysdeps/posix ports/sysdeps/arm/armv7 ports/sysdeps/arm/armv6t2 ports/sysdeps/arm/armv6 ports/sysdeps/arm/nptl ports/sysdeps/arm ports/sysdeps/arm/soft-fp sysdeps/wordsize-32 sysdeps/ieee754/flt-32 sysdeps/ieee754/dbl-64 sysdeps/ieee754 sysdeps/generic
checking for a BSD-compatible install... /nix/store/xdswdgz11w9lm9n9bzb6spl7dj45s2x2-coreutils-8.21/bin/install -c
checking whether ln -s works... yes
checking whether as is GNU as... yes
checking whether ld is GNU ld... yes
checking for as... as
checking version of as... 2.23.1, ok
checking for ld... ld
checking version of ld... 2.23.1, ok
checking for arm-unknown-linux-gnueabi-gcc... (cached) arm-unknown-linux-gnueabi-gcc
checking version of arm-unknown-linux-gnueabi-gcc... 4.8.2, ok
checking for gnumake... no
checking for gmake... no
checking for make... make
checking version of make... 3.82, ok
checking for gnumsgfmt... no
checking for gmsgfmt... no
checking for msgfmt... no
checking for makeinfo... no
checking for sed... sed
checking version of sed... 4.2.2, ok
checking for gawk... gawk
checking version of gawk... 4.1.0, ok
checking for arm-unknown-linux-gnueabi-nm... arm-unknown-linux-gnueabi-nm
configure: WARNING:
*** These auxiliary programs are missing or incompatible versions: msgfmt makeinfo
*** some features will be disabled.
*** Check the INSTALL file for required versions.
checking LD_LIBRARY_PATH variable... ok
checking whether GCC supports -static-libgcc... -static-libgcc
checking for bash... /bin/sh
checking for perl... no
checking for install-info... /usr/bin/install-info
checking for bison... /usr/bin/bison
checking for libc-friendly stddef.h... yes
checking whether we need to use -P to assemble .S files... no
checking for .set assembler directive... no
checking for assembler gnu_unique_object symbol type... yes
checking for .previous assembler directive... yes
checking for .protected and .hidden assembler directive... yes
checking whether __attribute__((visibility())) is supported... yes
checking for broken __attribute__((visibility()))... no
checking for broken __attribute__((alias()))... no
checking whether to put _rtld_local into .sdata section... no
checking for .preinit_array/.init_array/.fini_array support... no
configure: error: Need linker with .init_array/.fini_array support.
[q[q
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2739
