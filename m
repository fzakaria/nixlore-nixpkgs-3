From: "jhrr" <jhrr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build mpd on darwin
Date: Mon, 29 Feb 2016 15:41:19 +0000
Message-ID: <8880.c190261540@nixpkgs.nixlore.dev>
In-Reply-To: <8880@nixpkgs.nixlore.dev>
References: <8880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8880#issuecomment-190261540
X-GitHub-Login: jhrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this didn't get resolved and it's been a while... I have mpd failing to build on Darwin also, but with a different error, CoreAudio related. I'm using a local nixpkgs checked out at `56e68d`, OS X 10.11.3. Here's the failure:
```
installing ‘mpd-0.19.12’
these derivations will be built:
  /nix/store/0m4qj01im9xqr7i0l6q3vw92qiffx6kh-libsndfile-1.0.25.drv
  /nix/store/65v406jw216raci4ffc1wq162qwblv4l-libpulseaudio-8.0.drv
  /nix/store/w35rd93pfnvk0nim1110y15b40c8snk9-libsamplerate-0.1.8.drv
  /nix/store/7x5n3c4zxm4q91zx8h8zjwhkdzm7rgxc-libjack2-1.9.10.drv
  /nix/store/bhd856s22zls24p124a717bwwll6m6ar-mpg123-1.22.2.drv
  /nix/store/chjk95ghjhq4gq4jag92fyfzafpwc602-libmikmod-3.3.7.drv
  /nix/store/hc8ng3b4n0wlvncvipksqg6icx1gi6xf-libshout-2.3.1.drv
  /nix/store/y1h51lvlfs4nzvn46sannmzkyblkmnj3-fluidsynth-1.1.6.drv
  /nix/store/7wrcn1hqx4jhhb9dpb6whylmi6z864cw-mpd-0.19.12.drv
building path(s) ‘/nix/store/ybm8v8s7vx2vn5rnabaadrvlpj5qqfmx-libmikmod-3.3.7’
unpacking sources
unpacking source archive /nix/store/6hijc958gqm9rs6mdmccylcmjggfhvqh-libmikmod-3.3.7.tar.gz
source root is libmikmod-3.3.7
setting SOURCE_DATE_EPOCH to timestamp 1409471810 of file libmikmod-3.3.7/libmikmod.spec
patching sources
configuring
fixing libtool script ./autotools/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/ybm8v8s7vx2vn5rnabaadrvlpj5qqfmx-libmikmod-3.3.7  
checking for a BSD-compatible install... /nix/store/rznhi2hyzcgckk7yb2662lr57sb906ps-coreutils-8.24/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/rznhi2hyzcgckk7yb2662lr57sb906ps-coreutils-8.24/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking build system type... x86_64-apple-darwin15.3.0
checking host system type... x86_64-apple-darwin15.3.0
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking for style of include used by make... GNU
checking dependency style of clang... none
checking whether ln -s works... yes
checking whether make sets $(MAKE)... (cached) yes
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/2x4klqvqh6b9gqvif9gkh205blnrxv2l-gnused-4.2.2/bin/sed
checking for grep that handles long lines and -e... /nix/store/4blpcy1ar2yq6qv3fzz91cdvzsgnp23q-gnugrep-2.22/bin/grep
checking for egrep... /nix/store/4blpcy1ar2yq6qv3fzz91cdvzsgnp23q-gnugrep-2.22/bin/grep -E
checking for fgrep... /nix/store/4blpcy1ar2yq6qv3fzz91cdvzsgnp23q-gnugrep-2.22/bin/grep -F
checking for ld used by clang... /nix/store/cazk1ri41prggxns8mvs5nschrq3mz6p-clang-wrapper-3.7.1/bin/ld
checking if the linker (/nix/store/cazk1ri41prggxns8mvs5nschrq3mz6p-clang-wrapper-3.7.1/bin/ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... /nix/store/scw8qcqjzqa0gn7vwng5k5fcms4bsmda-cctools-binutils-darwin/bin/nm
checking the name lister (/nix/store/scw8qcqjzqa0gn7vwng5k5fcms4bsmda-cctools-binutils-darwin/bin/nm) interface... BSD nm
checking the maximum length of command line arguments... 196608
checking how to convert x86_64-apple-darwin15.3.0 file names to x86_64-apple-darwin15.3.0 format... func_convert_file_noop
checking how to convert x86_64-apple-darwin15.3.0 file names to toolchain format... func_convert_file_noop
checking for /nix/store/cazk1ri41prggxns8mvs5nschrq3mz6p-clang-wrapper-3.7.1/bin/ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... pass_all
checking for dlltool... dlltool
checking how to associate runtime and link libraries... printf %s\n
checking for ar... ar
checking for archiver @FILE support... no
checking for strip... strip
checking for ranlib... ranlib
checking command to parse /nix/store/scw8qcqjzqa0gn7vwng5k5fcms4bsmda-cctools-binutils-darwin/bin/nm output from clang object... ok
checking for sysroot... no
checking for a working dd... /nix/store/rznhi2hyzcgckk7yb2662lr57sb906ps-coreutils-8.24/bin/dd
checking how to truncate binary pipes... /nix/store/rznhi2hyzcgckk7yb2662lr57sb906ps-coreutils-8.24/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking for dsymutil... dsymutil
checking for nmedit... no
checking for lipo... lipo
checking for otool... otool
checking for otool64... no
checking for -single_module linker flag... yes
checking for -exported_symbols_list linker flag... yes
checking for -force_load linker flag... yes
checking how to run the C preprocessor... clang -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if clang supports -fno-rtti -fno-exceptions... yes
checking for clang option to produce PIC... -fno-common -DPIC
checking if clang PIC flag -fno-common -DPIC works... yes
checking if clang static flag -static works... no
checking if clang supports -c -o file.o... yes
checking if clang supports -c -o file.o... (cached) yes
checking whether the clang linker (/nix/store/cazk1ri41prggxns8mvs5nschrq3mz6p-clang-wrapper-3.7.1/bin/ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin15.3.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking whether clang needs -traditional... no
checking for an ANSI C-conforming const... yes
checking if compiler understands the signed keyword... yes
checking for pid_t... yes
checking for size_t... yes
checking whether byte ordering is bigendian... no
checking for ANSI C header files... (cached) yes
checking for sys/wait.h that is POSIX.1 compatible... yes
checking fcntl.h usability... yes
checking fcntl.h presence... yes
checking for fcntl.h... yes
checking limits.h usability... yes
checking limits.h presence... yes
checking for limits.h... yes
checking malloc.h usability... no
checking malloc.h presence... no
checking for malloc.h... no
checking for memory.h... (cached) yes
checking for strings.h... (cached) yes
checking sys/ioctl.h usability... yes
checking sys/ioctl.h presence... yes
checking for sys/ioctl.h... yes
checking for unistd.h... (cached) yes
checking for posix_memalign... yes
checking for setenv... yes
checking for snprintf... yes
checking for srandom... yes
checking for memcmp... yes
checking for strcasecmp... yes
checking for strdup... yes
checking for strstr... yes
checking for floor in -lm... yes
checking for dlfcn.h... (cached) yes
checking for dlopen in -lc... yes
checking wherever dynamically loaded symbols need underscores... no
checking if compiler recognizes -pthread... yes
checking if RTLD_GLOBAL is defined... yes
checking if inlining functions is safe... yes
checking if compiler is pgcc... no
checking whether to use sse2... no
checking if compiler supports visibility attributes... yes
configure: creating ./config.status
config.status: creating libmikmod-config
config.status: creating libmikmod.pc
config.status: creating libmikmod.spec
config.status: creating Makefile
config.status: creating docs/Makefile
config.status: creating docs/libmikmod-config.1
config.status: creating dlapi/Makefile
config.status: creating drivers/Makefile
config.status: creating drivers/dos/Makefile
config.status: creating include/Makefile
config.status: creating loaders/Makefile
config.status: creating mmio/Makefile
config.status: creating playercode/Makefile
config.status: creating posix/Makefile
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands

Library configuration:

  Source code location: .
  Compiler: clang
  Compiler flags: -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden
  Debug version: no
  SIMD optimizations: no
  Dynamically loaded drivers whenever possible: yes, sun style
  Drivers to be compiled: osx stdout pipe aiff wav raw nosound
  Install path: /nix/store/ybm8v8s7vx2vn5rnabaadrvlpj5qqfmx-libmikmod-3.3.7/lib, /nix/store/ybm8v8s7vx2vn5rnabaadrvlpj5qqfmx-libmikmod-3.3.7/include

building
make flags: SHELL=/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash    
make  all-recursive
make[1]: Entering directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7'
Making all in drivers
make[2]: Entering directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/drivers'
Making all in dos
make[3]: Entering directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/drivers/dos'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/drivers/dos'
make[3]: Entering directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/drivers'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/drivers'
make[2]: Leaving directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/drivers'
Making all in include
make[2]: Entering directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/include'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/include'
Making all in loaders
make[2]: Entering directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/loaders'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/loaders'
Making all in mmio
make[2]: Entering directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/mmio'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/mmio'
Making all in playercode
make[2]: Entering directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/playercode'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/playercode'
Making all in posix
make[2]: Entering directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/posix'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/posix'
Making all in dlapi
make[2]: Entering directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/dlapi'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/dlapi'
Making all in docs
make[2]: Entering directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/docs'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7/docs'
make[2]: Entering directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7'
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o dlapi/dl_hpux.lo dlapi/dl_hpux.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c dlapi/dl_hpux.c  -fno-common -DPIC -o dlapi/.libs/dl_hpux.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_AF.lo drivers/drv_AF.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_AF.c  -fno-common -DPIC -o drivers/.libs/drv_AF.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_aiff.lo drivers/drv_aiff.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_aiff.c  -fno-common -DPIC -o drivers/.libs/drv_aiff.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_ahi.lo drivers/drv_ahi.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_ahi.c  -fno-common -DPIC -o drivers/.libs/drv_ahi.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_aix.lo drivers/drv_aix.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_aix.c  -fno-common -DPIC -o drivers/.libs/drv_aix.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_alsa.lo drivers/drv_alsa.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_alsa.c  -fno-common -DPIC -o drivers/.libs/drv_alsa.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_dart.lo drivers/drv_dart.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_dart.c  -fno-common -DPIC -o drivers/.libs/drv_dart.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_dc.lo drivers/drv_dc.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_dc.c  -fno-common -DPIC -o drivers/.libs/drv_dc.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_ds.lo drivers/drv_ds.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_ds.c  -fno-common -DPIC -o drivers/.libs/drv_ds.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_esd.lo drivers/drv_esd.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_esd.c  -fno-common -DPIC -o drivers/.libs/drv_esd.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_gp32.lo drivers/drv_gp32.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_gp32.c  -fno-common -DPIC -o drivers/.libs/drv_gp32.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_hp.lo drivers/drv_hp.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_hp.c  -fno-common -DPIC -o drivers/.libs/drv_hp.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_mac.lo drivers/drv_mac.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_mac.c  -fno-common -DPIC -o drivers/.libs/drv_mac.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_nas.lo drivers/drv_nas.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_nas.c  -fno-common -DPIC -o drivers/.libs/drv_nas.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_nos.lo drivers/drv_nos.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_nos.c  -fno-common -DPIC -o drivers/.libs/drv_nos.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_openal.lo drivers/drv_openal.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_openal.c  -fno-common -DPIC -o drivers/.libs/drv_openal.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_os2.lo drivers/drv_os2.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_os2.c  -fno-common -DPIC -o drivers/.libs/drv_os2.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_osles.lo drivers/drv_osles.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_osles.c  -fno-common -DPIC -o drivers/.libs/drv_osles.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_oss.lo drivers/drv_oss.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_oss.c  -fno-common -DPIC -o drivers/.libs/drv_oss.o
/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash ./libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./include  -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c -o drivers/drv_osx.lo drivers/drv_osx.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./include -DMIKMOD_BUILD=1 -g -O2 -ffast-math -fno-common -Wall -DSYM_VISIBILITY -fvisibility=hidden -c drivers/drv_osx.c  -fno-common -DPIC -o drivers/.libs/drv_osx.o
drivers/drv_osx.c:75:10: fatal error: 'CoreAudio/AudioHardware.h' file not found
#include <CoreAudio/AudioHardware.h>
         ^
1 error generated.
Makefile:1013: recipe for target 'drivers/drv_osx.lo' failed
make[2]: *** [drivers/drv_osx.lo] Error 1
make[2]: Leaving directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7'
Makefile:1078: recipe for target 'all-recursive' failed
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-libmikmod-3.3.7.drv-0/libmikmod-3.3.7'
Makefile:459: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/chjk95ghjhq4gq4jag92fyfzafpwc602-libmikmod-3.3.7.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/7wrcn1hqx4jhhb9dpb6whylmi6z864cw-mpd-0.19.12.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/7wrcn1hqx4jhhb9dpb6whylmi6z864cw-mpd-0.19.12.drv’ failed
```
