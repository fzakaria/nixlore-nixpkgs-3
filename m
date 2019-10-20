From: "regadas" <regadas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graalvm: build error
Date: Sun, 20 Oct 2019 21:53:47 +0000
Message-ID: <71471.c544296692@nixpkgs.nixlore.dev>
In-Reply-To: <71471@nixpkgs.nixlore.dev>
References: <71471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71471#issuecomment-544296692
X-GitHub-Login: regadas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In darwin building graalvm results in:

```
these derivations will be built:
  /nix/store/0p63ppbivswsrx26z1d6pndhdxj2b1cr-mx-cache.drv
  /nix/store/lqhfc3lsq61mfnd83gpc02ys8n5yd319-mx-cache.drv
  /nix/store/ikm585rg8z1mx6qr2v6vadjqr40q26d2-jvmci-19.2-b01.drv
  /nix/store/vbsyl9jqsz7wygqm9i43r1zwyi1g2614-glibc-2.27.drv
  /nix/store/qfhczba3mzf1hcsq08wws2c9pg7iqr6w-graal-19.1.1.drv
  /nix/store/kf9sv62ih7mkbylpqk2mh8a33f7dx44b-sbt-1.3.3.drv
building '/nix/store/vbsyl9jqsz7wygqm9i43r1zwyi1g2614-glibc-2.27.drv'...
unpacking sources
unpacking source archive /nix/store/n6qj1za8wqq97jqijhskk4bmvygql47k-glibc-2.27.tar.xz
source root is glibc-2.27
setting SOURCE_DATE_EPOCH to timestamp 1517501838 of file glibc-2.27/wctype/wctype_l.c
patching sources
applying patch /nix/store/r0rc2prwi70hgw4jray5a8sd41fhvjm7-rpcgen-path.patch
patching file sunrpc/rpc_main.c
applying patch /nix/store/pp29isd0nvy4jrm9q2f92pjlc83xwa0i-nix-locale-archive.patch
patching file locale/loadarchive.c
patching file locale/programs/locale.c
patching file locale/programs/locarchive.c
applying patch /nix/store/5212825a2npxaf7qd81sxfrqq6219rlx-dont-use-system-ld-so-cache.patch
patching file elf/ldconfig.c
patching file elf/Makefile
patching file sysdeps/generic/dl-cache.h
applying patch /nix/store/mnglr8rr7nl444h7p50ysyq8qd0fm1lm-dont-use-system-ld-so-preload.patch
patching file elf/rtld.c
Hunk #1 succeeded at 1625 (offset 112 lines).
applying patch /nix/store/za0pg7fmysrcwrqcal26fnmzw6vycgdn-fix_path_attribute_in_getconf.patch
patching file sysdeps/unix/confstr.h
applying patch /nix/store/xkd50xxii6k7l1kmw4l5x6xzbhamcs87-allow-kernel-2.6.32.patch
patching file sysdeps/unix/sysv/linux/configure
patching file sysdeps/unix/sysv/linux/configure.ac
patching file sysdeps/unix/sysv/linux/dl-osinfo.h
applying patch /nix/store/nqa9d4yxz1l2cgswzqr1pkm4jfrksm0q-locale-C.diff
patching file localedata/locales/C
applying patch /nix/store/7kw224hdyxd7115lrqh9a4dv2x8msq2s-fix-x64-abi.patch
patching file elf/dl-tls.c
Hunk #1 succeeded at 818 (offset -9 lines).
applying patch /nix/store/ba9r5nbm6nrr0a0l9hnbrrwpf5xfi9m7-darwin-cross-build.patch
patching file Makefile.in
patching file Makerules
patching file sunrpc/rpc_main.c
patching file sunrpc/rpc_scan.c
configuring
configure flags: --disable-static --prefix=/nix/store/7p414x258mfvj983601xgzh71kpbb93p-glibc-2.27 --bindir=/nix/store/03w3z6wfcdrq9806n3dng2sqiwddwcbc-glibc-2.27-bin/bin --sbindir=/nix/store/03w3z6wfcdrq9806n3dng2sqiwddwcbc-glibc-2.27-bin/sbin --includedir=/nix/store/1qfzb4zfbljzzd1341q9rmbdfnnfcdg2-glibc-2.27-dev/include --oldincludedir=/nix/store/1qfzb4zfbljzzd1341q9rmbdfnnfcdg2-glibc-2.27-dev/include --mandir=/nix/store/03w3z6wfcdrq9806n3dng2sqiwddwcbc-glibc-2.27-bin/share/man --infodir=/nix/store/03w3z6wfcdrq9806n3dng2sqiwddwcbc-glibc-2.27-bin/share/info --docdir=/nix/store/7p414x258mfvj983601xgzh71kpbb93p-glibc-2.27/share/doc/glibc --libdir=/nix/store/7p414x258mfvj983601xgzh71kpbb93p-glibc-2.27/lib --libexecdir=/nix/store/7p414x258mfvj983601xgzh71kpbb93p-glibc-2.27/libexec --localedir=/nix/store/7p414x258mfvj983601xgzh71kpbb93p-glibc-2.27/share/locale -C --enable-add-ons --enable-obsolete-nsl --enable-obsolete-rpc --sysconfdir=/etc --enable-stackguard-randomization --with-headers=/nix/store/1njb3faqzgmjykm091nbks8mv1pksdzl-linux-headers-4.19.16/include --disable-profile --enable-kernel=3.2.0
configure: creating cache config.cache
checking build system type... x86_64-apple-darwin19.0.0
checking host system type... x86_64-apple-darwin19.0.0
checking for gcc... clang
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for readelf... no
checking whether we are using the GNU C++ compiler... yes
checking whether clang++ accepts -g... yes
checking whether clang++ can link programs... no
checking for sysdeps preconfigure fragments... aarch64 alpha arm hppa i386 m68k microblaze mips nios2 powerpc riscv s390 sh sparc tile x86_64 checking whether clang compiles in -mx32 mode by default... no

configure: error:
*** The GNU C library is currently unavailable for this platform.
*** If you are interested in seeing glibc on this platform visit
*** the "How to submit a new port" in the wiki:
***   https://sourceware.org/glibc/wiki/#Development
*** and join the community!
builder for '/nix/store/vbsyl9jqsz7wygqm9i43r1zwyi1g2614-glibc-2.27.drv' failed with exit code 1
cannot build derivation '/nix/store/qfhczba3mzf1hcsq08wws2c9pg7iqr6w-graal-19.1.1.drv': 1 dependencies couldn't be built
```
