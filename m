From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.31.1 -> 2.34
Date: Tue, 05 May 2020 12:27:15 +0000
Message-ID: <85951.c624025143@nixpkgs.nixlore.dev>
In-Reply-To: <85951@nixpkgs.nixlore.dev>
References: <85951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85951#issuecomment-624025143
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked in to what's going on here. I think the root cause is mixing binutils 2.31 with binutils >= 2.32.

Some details:

Various downstream builds seem to fail due to using `lchmod`, and can be fixed by specifying `set ac_cv_func_lchmod=no` as in c5e3472e2072ed0998571ce3961b8df65e2862cc. In the version of glibc we use, `lchmod` is not implemented and should always result in `checking for lchmod... no`. Even though glibc doesn't implement `lchmod`, it does provide a stub for it. When a function is stubbed, an entry is written into `stubs.h` that autoconf uses to exclude stubs from its results. This file lives at `${glibc.dev}/include/gnu/stubs-64.h` (on x86_64, it differs per platform). In this branch this file contains no stubs and the incorrect `yes` result is returned.

So why does this file contain no stubs? The build log for a failed glibc shows:
```
(cd /build/build/csu/.; objdump -h init-first.o libc-start.o sysdep.o version.o [...]
gawk '/\.gnu\.glibc-stub\./ { \
          sub(/\.gnu\.glibc-stub\./, "", $2); \
          stubs[$2] = 1; } \
        END { for (s in stubs) print "#define __stub_" s }' > /build/build/csu/stubsT
objdump: init-first.o: unable to initialize decompress status for section .debug_info
objdump: init-first.o: unable to initialize decompress status for section .debug_info
objdump: init-first.o: file format not recognized
objdump: libc-start.o: unable to initialize decompress status for section .debug_info
objdump: libc-start.o: unable to initialize decompress status for section .debug_info
objdump: libc-start.o: file format not recognized
objdump: sysdep.o: unable to initialize decompress status for section .debug_info
objdump: sysdep.o: unable to initialize decompress status for section .debug_info
objdump: sysdep.o: file format not recognized
objdump: version.o: unable to initialize decompress status for section .debug_info
objdump: version.o: unable to initialize decompress status for section .debug_info
objdump: version.o: file format not recognized
[...]
```

A shell pipeline has masked a critical error in the glibc build.

The [internet says](https://wiki.gentoo.org/wiki/Binutils_2.32_upgrade_notes/elfutils_0.175:_unable_to_initialize_decompress_status_for_section_.debug_info) this is a mutual incompatibility between binutils 2.31 and binutils >= 2.32 due to a bug fix appearing in binutils 2.32.

I'm not yet familiar with how stdenv bootstrapping transitions from bootstrap binary binutils (ie, 2.31, I assume) to the in-tree version (2.34, as of this PR). A simple resolution would be a synchronized update of the bootstrap binaries and the in-tree version such that old and new never mix. I'm hoping there's a simpler resolution from tweaking the bootstrapping.
