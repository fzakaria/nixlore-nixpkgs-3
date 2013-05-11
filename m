From: "danieroux" <danieroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: On OSX, `nix-env -Ki guile-2.0.9` fails with "C compiler cannot create executables".
Date: Sat, 11 May 2013 15:22:11 +0000
Message-ID: <522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522
X-GitHub-Login: danieroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First time trying nixpkgs:

$ gcc --version
i686-apple-darwin11-llvm-gcc-4.2 (GCC) 4.2.1 (Based on Apple Inc. build 5658) (LLVM build 2335.15.00)

$ nix-env -Ki guile-2.0.9
# Fails with: "configure: error: C compiler cannot create executables"

$ cat config.log
uname -m = x86_64
uname -r = 11.4.2
uname -s = Darwin
uname -v = Darwin Kernel Version 11.4.2: Thu Aug 23 16:25:48 PDT 2012; root:xnu-1699.32.7~1/RELEASE_X86_64

/usr/bin/uname -p = i386
/bin/uname -X     = unknown

/bin/arch              = unknown
/usr/bin/arch -k       = unknown
/usr/convex/getsysinfo = unknown
/usr/bin/hostinfo      = Mach kernel version:
         Darwin Kernel Version 11.4.2: Thu Aug 23 16:25:48 PDT 2012; root:xnu-1699.32.7~1/RELEASE_X86_64
Kernel configured for up to 4 processors.
2 processors are physically available.
4 processors are logically available.
Processor type: i486 (Intel 80486)
Processors active: 0 1 2 3
Primary memory available: 4.00 gigabytes
Default processor set: 157 tasks, 769 threads, 4 processors
Load average: 8.34, Mach factor: 0.46
/bin/machine           = unknown
/usr/bin/oslevel       = unknown
/bin/universe          = unknown

PATH: /nix/store/bablfbdqm8jl0j3nn2d24bf1ncmhz1bq-gawk-4.0.2/bin
PATH: /nix/store/cfxsss28q59cihna46a1awqwg52lf4aq-pkg-config-0.23/bin
PATH: /nix/store/qpig7vbi53pzh49lp1njqzz6b0vacrdh-readline-6.2/bin
PATH: /nix/store/mnxb0xn87f85xs9hbf5q64svdfbf12fs-ncurses-5.9/bin
PATH: /nix/store/hdamn7sbap6kdy89xz68ss90hk54f0s3-libtool-2.4.2/bin
PATH: /nix/store/gfsl9cd30ab9v0iv2wk2b8hbcri4zh54-libiconv-1.13.1/bin
PATH: /nix/store/6403j4wrqbc4bgia69k9drsbggd0vn7k-gcc-wrapper-4.6.3/bin
PATH: /nix/store/871rmqpmy0prsl3hnq3f0nx3603x7dbj-coreutils-8.19/bin
PATH: /nix/store/adg9mlmg347k9ypq22dckqmzqkl72z4f-findutils-4.4.2/bin
PATH: /nix/store/zy27vsm8q6pqjb8pipfhimq3k891lj2v-diffutils-3.2/bin
PATH: /nix/store/l5pdaahf6nqmpcy0gz5k2zdkj6z7dqsn-gnused-4.2.1/bin
PATH: /nix/store/a1y4c2kapzycsrkn8x9mh86qwxcjan0p-gnugrep-2.14/bin
PATH: /nix/store/bablfbdqm8jl0j3nn2d24bf1ncmhz1bq-gawk-4.0.2/bin
PATH: /nix/store/si7avclhf23ii66j6ab0i1fphjns9z1n-gnutar-1.26/bin
PATH: /nix/store/vb1a7wkiz8hl81p1zwnga0h6fy1p1l98-gzip-1.5/bin
PATH: /nix/store/amjgp996s8sbdgs9n9wv6fdzm9j73pdd-bzip2-1.0.6/bin
PATH: /nix/store/4zii8105i27alw3md9xha8g46ybphb14-gnumake-3.82/bin
PATH: /nix/store/jxi3kc3h7pg9ykyixlbgnlrndvnb0rxm-bash-4.2-p42/bin
PATH: /nix/store/93639x5i8ri6cmnjpl9hlnf85aj41dn7-patch-2.7.1/bin
PATH: /nix/store/nv84ayl1s3yn1b57pdab11pn8m514i87-xz-5.0.4/bin
PATH: /nix/store/psjcxzjlyv3alvi2dsyiyd1j1b756cd3-gcc-4.6.3/bin
PATH: /nix/store/3y3300pb3zwywb7qh5mzvxp1gf7za8l1-native-darwin-cctools-wrapper/bin
PATH: /nix/store/871rmqpmy0prsl3hnq3f0nx3603x7dbj-coreutils-8.19/bin
## -----------
## Core tests.
## -----------

configure:4010: checking for a BSD-compatible install
configure:4078: result: /nix/store/871rmqpmy0prsl3hnq3f0nx3603x7dbj-coreutils-8.19/bin/install -c
configure:4089: checking whether build environment is sane
configure:4144: result: yes
configure:4295: checking for a thread-safe mkdir -p
configure:4334: result: /nix/store/871rmqpmy0prsl3hnq3f0nx3603x7dbj-coreutils-8.19/bin/mkdir -p
configure:4341: checking for gawk
configure:4357: found /nix/store/bablfbdqm8jl0j3nn2d24bf1ncmhz1bq-gawk-4.0.2/bin/gawk
configure:4368: result: gawk
configure:4379: checking whether make sets $(MAKE)
configure:4401: result: yes
configure:4430: checking whether make supports nested variables
configure:4447: result: yes
configure:4528: checking whether make supports nested variables
configure:4545: result: yes
configure:4580: checking build system type
configure:4594: result: x86_64-apple-darwin11.4.2
configure:4614: checking host system type
configure:4627: result: x86_64-apple-darwin11.4.2
configure:5001: checking for gcc
configure:5017: found /nix/store/6403j4wrqbc4bgia69k9drsbggd0vn7k-gcc-wrapper-4.6.3/bin/gcc
configure:5028: result: gcc
configure:5257: checking for C compiler version
configure:5266: gcc --version >&5
gcc (GCC) 4.6.3
Copyright (C) 2011 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

configure:5277: $? = 0
configure:5266: gcc -v >&5
Using built-in specs.
COLLECT_GCC=/nix/store/psjcxzjlyv3alvi2dsyiyd1j1b756cd3-gcc-4.6.3/bin/gcc
COLLECT_LTO_WRAPPER=/nix/store/psjcxzjlyv3alvi2dsyiyd1j1b756cd3-gcc-4.6.3/libexec/gcc/x86_64-apple-darwin10.2.0/4.6.3/lto-wrapper
Target: x86_64-apple-darwin10.2.0
Configured with:
Thread model: posix
gcc version 4.6.3 (GCC)
configure:5277: $? = 0
configure:5266: gcc -V >&5
gcc: error: unrecognized option '-V'
gcc: fatal error: no input files
compilation terminated.
configure:5277: $? = 1
configure:5266: gcc -qversion >&5
gcc: error: unrecognized option '-qversion'
gcc: fatal error: no input files
compilation terminated.
configure:5277: $? = 1
configure:5297: checking whether the C compiler works
configure:5319: gcc   -lgcc_s conftest.c  >&5
ld: library not found for -lgcc_s
collect2: ld returned 1 exit status
configure:5323: $? = 1
configure:5361: result: no
configure: failed program was:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522
