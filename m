From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] gd: fix darwin build
Date: Thu, 14 Jul 2016 03:22:24 +0000
Message-ID: <16940.c232547051@nixpkgs.nixlore.dev>
In-Reply-To: <16940@nixpkgs.nixlore.dev>
References: <16940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16940#issuecomment-232547051
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, now I'm concerned about how pure the darwin stdenv is 😦 this doesn't build here:

As you wrote it:
```
$ nix-build -A gd
these derivations will be built:
  /nix/store/zym546a7vnrcvl6qc9pnwr29xa2w0src-gd-2.2.2.drv
building path(s) ‘/nix/store/f0nwiq0pai1j5lmi6gqz0zl9z0c050ic-gd-2.2.2-bin’, ‘/nix/store/h270iwh6gpls41qrlclvr66dkzzapbbz-gd-2.2.2’, ‘/nix/store/y5y99v2fq5qzcfjk82an96vskavrbw0x-gd-2.2.2-dev’
unpacking sources
unpacking source archive /nix/store/myy53ycrkgqs879hgncd31520rickka2-libgd-2.2.2.tar.xz
source root is libgd-2.2.2
setting SOURCE_DATE_EPOCH to timestamp 1466747535 of file libgd-2.2.2/tests/Makefile.in
patching sources
applying patch /nix/store/knvm1m9fwxghxbijb6wz9m2qfj2zjiga-libtool.patch
patching file configure.ac
patch unexpectedly ends in middle of line
Hunk #1 succeeded at 38 with fuzz 1.
configuring
fixing libtool script ./config/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/h270iwh6gpls41qrlclvr66dkzzapbbz-gd-2.2.2         --bindir=/nix/store/f0nwiq0pai1j5lmi6gqz0zl9z0c050ic-gd-2.2.2-bin/bin --sbindir=/nix/store/f0nwiq0pai1j5lmi6gqz0zl9z0c050ic-gd-2.2.2-bin/sbin         --includedir=/nix/store/y5y99v2fq5qzcfjk82an96vskavrbw0x-gd-2.2.2-dev/include --oldincludedir=/nix/store/y5y99v2fq5qzcfjk82an96vskavrbw0x-gd-2.2.2-dev/include         --mandir=/nix/store/f0nwiq0pai1j5lmi6gqz0zl9z0c050ic-gd-2.2.2-bin/share/man --infodir=/nix/store/f0nwiq0pai1j5lmi6gqz0zl9z0c050ic-gd-2.2.2-bin/share/info         --docdir=/nix/store/h270iwh6gpls41qrlclvr66dkzzapbbz-gd-2.2.2/share/doc/gd         --libdir=/nix/store/h270iwh6gpls41qrlclvr66dkzzapbbz-gd-2.2.2/lib --libexecdir=/nix/store/h270iwh6gpls41qrlclvr66dkzzapbbz-gd-2.2.2/libexec         --localedir=/nix/store/h270iwh6gpls41qrlclvr66dkzzapbbz-gd-2.2.2/share/locale         CFLAGS='-Wno-error=unused-command-line-argument' 
checking build system type... x86_64-apple-darwin15.4.0
checking host system type... x86_64-apple-darwin15.4.0
checking for a BSD-compatible install... /nix/store/s1vkjmshxg2vz7cvpfwrg0c4h91qqzl2-coreutils-8.25/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/s1vkjmshxg2vz7cvpfwrg0c4h91qqzl2-coreutils-8.25/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking for style of include used by make... GNU
checking for gcc... clang
checking whether the C compiler works... no
configure: error: in `/private/var/folders/f2/18n30h057611nz0cy1ng9bhc0000gn/T/nix-build-gd-2.2.2.drv-0/libgd-2.2.2':
configure: error: C compiler cannot create executables
See `config.log' for more details
builder for ‘/nix/store/zym546a7vnrcvl6qc9pnwr29xa2w0src-gd-2.2.2.drv’ failed with exit code 77
error: build of ‘/nix/store/zym546a7vnrcvl6qc9pnwr29xa2w0src-gd-2.2.2.drv’ failed

```
If I remove the `CFLAGS` you set:
```
$ nix-build -A gd
these derivations will be built:
  /nix/store/jjpkzq9mkbx0khhcfwdrc56ifhz7l6gj-gd-2.2.2.drv
building path(s) ‘/nix/store/96nnd6l84hxkqi7jxj4npb6c26gfpcvn-gd-2.2.2-bin’, ‘/nix/store/nnaii4kfbbfvx8rq47djd6w5a0bz2bpi-gd-2.2.2-dev’, ‘/nix/store/xybp0d3j06l2vzplm9f1wd0r0jj0a1zl-gd-2.2.2’
unpacking sources
unpacking source archive /nix/store/myy53ycrkgqs879hgncd31520rickka2-libgd-2.2.2.tar.xz
source root is libgd-2.2.2
setting SOURCE_DATE_EPOCH to timestamp 1466747535 of file libgd-2.2.2/tests/Makefile.in
patching sources
applying patch /nix/store/knvm1m9fwxghxbijb6wz9m2qfj2zjiga-libtool.patch
patching file configure.ac
patch unexpectedly ends in middle of line
Hunk #1 succeeded at 38 with fuzz 1.
configuring
fixing libtool script ./config/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/xybp0d3j06l2vzplm9f1wd0r0jj0a1zl-gd-2.2.2         --bindir=/nix/store/96nnd6l84hxkqi7jxj4npb6c26gfpcvn-gd-2.2.2-bin/bin --sbindir=/nix/store/96nnd6l84hxkqi7jxj4npb6c26gfpcvn-gd-2.2.2-bin/sbin         --includedir=/nix/store/nnaii4kfbbfvx8rq47djd6w5a0bz2bpi-gd-2.2.2-dev/include --oldincludedir=/nix/store/nnaii4kfbbfvx8rq47djd6w5a0bz2bpi-gd-2.2.2-dev/include         --mandir=/nix/store/96nnd6l84hxkqi7jxj4npb6c26gfpcvn-gd-2.2.2-bin/share/man --infodir=/nix/store/96nnd6l84hxkqi7jxj4npb6c26gfpcvn-gd-2.2.2-bin/share/info         --docdir=/nix/store/xybp0d3j06l2vzplm9f1wd0r0jj0a1zl-gd-2.2.2/share/doc/gd         --libdir=/nix/store/xybp0d3j06l2vzplm9f1wd0r0jj0a1zl-gd-2.2.2/lib --libexecdir=/nix/store/xybp0d3j06l2vzplm9f1wd0r0jj0a1zl-gd-2.2.2/libexec         --localedir=/nix/store/xybp0d3j06l2vzplm9f1wd0r0jj0a1zl-gd-2.2.2/share/locale          
checking build system type... x86_64-apple-darwin15.4.0
checking host system type... x86_64-apple-darwin15.4.0
checking for a BSD-compatible install... /nix/store/s1vkjmshxg2vz7cvpfwrg0c4h91qqzl2-coreutils-8.25/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/s1vkjmshxg2vz7cvpfwrg0c4h91qqzl2-coreutils-8.25/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking for style of include used by make... GNU
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking whether clang understands -c and -o together... yes
checking dependency style of clang... none
checking for ar... ar
checking the archiver (ar) interface... ar
checking for clang option to accept ISO C99... none needed
checking for clang option to accept ISO Standard C... (cached) none needed
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/qarm5b05833vwq2yaxp5j6zfkd9ga96v-gnused-4.2.2/bin/sed
checking for grep that handles long lines and -e... /nix/store/s3qgdnmz9zdhp6286fmp95np7f3k98qm-gnugrep-2.25/bin/grep
checking for egrep... /nix/store/s3qgdnmz9zdhp6286fmp95np7f3k98qm-gnugrep-2.25/bin/grep -E
checking for fgrep... /nix/store/s3qgdnmz9zdhp6286fmp95np7f3k98qm-gnugrep-2.25/bin/grep -F
checking for ld used by clang... /nix/store/amz2b7wdylfs34l96163lj8b49xhb50j-clang-wrapper-3.7.1/bin/ld
checking if the linker (/nix/store/amz2b7wdylfs34l96163lj8b49xhb50j-clang-wrapper-3.7.1/bin/ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... /nix/store/zc2pmgijiiala45mcmbkwp8gqlm99ngr-cctools-binutils-darwin/bin/nm
checking the name lister (/nix/store/zc2pmgijiiala45mcmbkwp8gqlm99ngr-cctools-binutils-darwin/bin/nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 196608
checking whether the shell understands some XSI constructs... yes
checking whether the shell understands "+="... yes
checking how to convert x86_64-apple-darwin15.4.0 file names to x86_64-apple-darwin15.4.0 format... func_convert_file_noop
checking how to convert x86_64-apple-darwin15.4.0 file names to toolchain format... func_convert_file_noop
checking for /nix/store/amz2b7wdylfs34l96163lj8b49xhb50j-clang-wrapper-3.7.1/bin/ld option to reload object files... -r
checking for objdump... no
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... no
checking for strip... strip
checking for ranlib... ranlib
checking command to parse /nix/store/zc2pmgijiiala45mcmbkwp8gqlm99ngr-cctools-binutils-darwin/bin/nm output from clang object... ok
checking for sysroot... no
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
checking whether the clang linker (/nix/store/amz2b7wdylfs34l96163lj8b49xhb50j-clang-wrapper-3.7.1/bin/ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin15.4.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking whether ln -s works... yes
checking whether make sets $(MAKE)... (cached) yes
checking for pkg-config... /nix/store/rz6svpfwigyx09vm58cpyv3ny4w3zj2m-pkg-config-0.29/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking for X... no
checking for ANSI C header files... (cached) yes
checking for dirent.h... yes
checking for errno.h... yes
checking for inttypes.h... (cached) yes
checking for limits.h... yes
checking for stddef.h... yes
checking for stdint.h... (cached) yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking for strings.h... (cached) yes
checking for unistd.h... (cached) yes
checking for sys/stat.h... (cached) yes
checking for sys/types.h... (cached) yes
checking for ld used by clang... /nix/store/amz2b7wdylfs34l96163lj8b49xhb50j-clang-wrapper-3.7.1/bin/ld
checking if the linker (/nix/store/amz2b7wdylfs34l96163lj8b49xhb50j-clang-wrapper-3.7.1/bin/ld) is GNU ld... no
checking for shared library run path origin... done
checking for iconv... no, consider installing GNU libiconv
checking iconv.h usability... no
checking iconv.h presence... no
checking for iconv.h... no
checking for sin... yes
checking whether pthreads work with -pthread... yes
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking if more special flags are required for pthreads... -D_THREAD_SAFE
checking for PTHREAD_PRIO_INHERIT... yes
checking for OpenMP flag of C compiler... unknown
checking whether to support zlib... auto
checking for LIBZ... yes
checking whether to support png... auto
checking for LIBPNG... yes
checking whether to support freetype... auto
checking for LIBFREETYPE... yes
checking whether to support fontconfig... auto
checking for LIBFONTCONFIG... yes
checking whether to support jpeg... auto
checking for jpeg_set_defaults in -ljpeg... yes
checking whether to support liq... auto
checking libimagequant.h usability... no
checking libimagequant.h presence... no
checking for libimagequant.h... no
configure: Disabling support for liq
checking whether to support xpm... auto
checking for LIBXPM... no
checking for XpmReadFileToXpmImage in -lXpm... no
configure: Disabling support for xpm
checking whether to support tiff... auto
checking for LIBTIFF... no
checking for TIFFClientOpen in -ltiff... no
configure: Disabling support for tiff
checking whether to support webp... auto
checking for WebPGetInfo in -lwebp... yes
checking for simple visibility declarations... yes
checking whether we are building for a Win32 host... no

** Configuration summary for libgd 2.2.2:

   Support for Zlib:                 yes
   Support for PNG library:          yes
   Support for JPEG library:         yes
   Support for WebP library:         yes
   Support for TIFF library:         no
   Support for Freetype 2.x library: yes
   Support for Fontconfig library:   yes
   Support for Xpm library:          no
   Support for liq library:          no
   Support for pthreads:             yes

checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating tests/Makefile
config.status: creating tests/test_config.h
config.status: creating config/Makefile
config.status: creating config/gdlib-config
config.status: creating config/gdlib.pc
config.status: creating src/config.h
config.status: executing depfiles commands
config.status: executing libtool commands
building
make flags: SHELL=/nix/store/kbrw0629vh9zi4rm3iskzp3p5lpyi2l4-bash-4.3-p42/bin/bash    
CDPATH="${ZSH_VERSION+.}:" && cd . && /nix/store/kbrw0629vh9zi4rm3iskzp3p5lpyi2l4-bash-4.3-p42/bin/bash /private/var/folders/f2/18n30h057611nz0cy1ng9bhc0000gn/T/nix-build-gd-2.2.2.drv-0/libgd-2.2.2/config/missing aclocal-1.14 -I m4
/private/var/folders/f2/18n30h057611nz0cy1ng9bhc0000gn/T/nix-build-gd-2.2.2.drv-0/libgd-2.2.2/config/missing: line 81: aclocal-1.14: command not found
WARNING: 'aclocal-1.14' is missing on your system.
         You should only need it if you modified 'acinclude.m4' or
         'configure.ac' or m4 files included by 'configure.ac'.
         The 'aclocal' program is part of the GNU Automake package:
         <http://www.gnu.org/software/automake>
         It also requires GNU Autoconf, GNU m4 and Perl in order to run:
         <http://www.gnu.org/software/autoconf>
         <http://www.gnu.org/software/m4/>
         <http://www.perl.org/>
make: *** [Makefile:387: aclocal.m4] Error 127
builder for ‘/nix/store/jjpkzq9mkbx0khhcfwdrc56ifhz7l6gj-gd-2.2.2.drv’ failed with exit code 2
error: build of ‘/nix/store/jjpkzq9mkbx0khhcfwdrc56ifhz7l6gj-gd-2.2.2.drv’ failed
```
I'm assuming it's because the patch is applied to the configure.ac and we're fetching the release tarball instead of the source repo, which then needs to be autoreconf'd and so on.
