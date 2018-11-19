From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fontconfig doesn't cross compile
Date: Mon, 19 Nov 2018 22:56:55 +0000
Message-ID: <50801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50801
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
these derivations will be built:
  /nix/store/7cphhm9lvy5y9v53wn7rbchq14yrcfhk-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf.drv
building '/nix/store/7cphhm9lvy5y9v53wn7rbchq14yrcfhk-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf.drv'...
unpacking sources
unpacking source archive /nix/store/6m54pia6wmc7bqp8d3n2vc1y5zpwa50x-fontconfig-2.12.6.tar.bz2
source root is fontconfig-2.12.6
setting SOURCE_DATE_EPOCH to timestamp 1505981313 of file fontconfig-2.12.6/doc/fontconfig-devel/x102.html
patching sources
applying patch /nix/store/9yd2q5syswijydybs52gr5p4m3y6bkrn-config-compat.patch-armv6l-unknown-linux-gnueabihf
patching file src/fccfg.c
Hunk #1 succeeded at 2141 (offset 71 lines).
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
configuring
fixing libtool script ./ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf --bindir=/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin --sbindir=/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/sbin --includedir=/nix/store/53dabr0pzhxzia7m87flwf7sykv0n1d2-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-dev/include --oldincludedir=/nix/store/53dabr0pzhxzia7m87flwf7sykv0n1d2-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-dev/include --mandir=/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/share/man --infodir=/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/share/info --docdir=/nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/doc/fontconfig --libdir=/nix/store/ybkppjj6knmh039yqszrzk5sggav5pfh-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-lib/lib --libexecdir=/nix/store/ybkppjj6knmh039yqszrzk5sggav5pfh-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-lib/libexec --localedir=/nix/store/ybkppjj6knmh039yqszrzk5sggav5pfh-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-lib/share/locale --with-arch=armv6l --with-cache-dir=/var/cache/fontconfig --disable-docs --with-default-fonts=/nix/store/8gn2b5vvlazg608cj1y5l4igp9rckmnq-dejavu-fonts-minimal-2.37 --with-arch=armv6l --build=x86_64-unknown-linux-gnu --host=armv6l-unknown-linux-gnueabihf
checking for a BSD-compatible install... /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c
checking whether build environment is sane... yes
checking for armv6l-unknown-linux-gnueabihf-strip... armv6l-unknown-linux-gnueabihf-strip
checking for a thread-safe mkdir -p... /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether make supports nested variables... (cached) yes
checking for armv6l-unknown-linux-gnueabihf-gcc... armv6l-unknown-linux-gnueabihf-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether armv6l-unknown-linux-gnueabihf-gcc accepts -g... yes
checking for armv6l-unknown-linux-gnueabihf-gcc option to accept ISO C89... none needed
checking whether armv6l-unknown-linux-gnueabihf-gcc understands -c and -o together... yes
checking for style of include used by make... GNU
checking dependency style of armv6l-unknown-linux-gnueabihf-gcc... none
checking how to run the C preprocessor... armv6l-unknown-linux-gnueabihf-gcc -E
checking for grep that handles long lines and -e... /nix/store/a7pnidn0y95axmhhkpm3vh7ws54qa324-gnugrep-3.1/bin/grep
checking for egrep... /nix/store/a7pnidn0y95axmhhkpm3vh7ws54qa324-gnugrep-3.1/bin/grep -E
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
checking minix/config.h usability... no
checking minix/config.h presence... no
checking for minix/config.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... 64
checking whether ln -s works... yes
checking whether make sets $(MAKE)... (cached) yes
checking for armv6l-unknown-linux-gnueabihf-pkg-config... no
checking for pkg-config... /nix/store/sbg7j9ghnhl3kiw5gck9khhr2wwd5y8f-pkg-config-0.29.2/bin/pkg-config
configure: WARNING: using cross tools not prefixed with host triplet
checking pkg-config is at least version 0.9.0... yes
checking for python... no
checking for python2... no
checking for python3... no
checking for python3.3... no
checking for python3.2... no
checking for python3.1... no
checking for python3.0... no
checking for python2.7... no
checking for python2.6... no
checking for python2.5... no
checking for python2.4... no
checking for python2.3... no
checking for python2.2... no
checking for python2.1... no
checking for python2.0... no
checking for RM macro... rm -f
checking build system type... x86_64-unknown-linux-gnu
checking host system type... armv6l-unknown-linux-gnueabihf
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/zj5pg6bcab6b5wllj87bmws432gh4sm6-gnused-4.5/bin/sed
checking for fgrep... /nix/store/a7pnidn0y95axmhhkpm3vh7ws54qa324-gnugrep-3.1/bin/grep -F
checking for ld used by armv6l-unknown-linux-gnueabihf-gcc... armv6l-unknown-linux-gnueabihf-ld
checking if the linker (armv6l-unknown-linux-gnueabihf-ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... armv6l-unknown-linux-gnueabihf-nm
checking the name lister (armv6l-unknown-linux-gnueabihf-nm) interface... BSD nm
checking the maximum length of command line arguments... 32768
checking how to convert x86_64-unknown-linux-gnu file names to armv6l-unknown-linux-gnueabihf format... func_convert_file_noop
checking how to convert x86_64-unknown-linux-gnu file names to toolchain format... func_convert_file_noop
checking for armv6l-unknown-linux-gnueabihf-ld option to reload object files... -r
checking for armv6l-unknown-linux-gnueabihf-objdump... armv6l-unknown-linux-gnueabihf-objdump
checking how to recognize dependent libraries... pass_all
checking for armv6l-unknown-linux-gnueabihf-dlltool... armv6l-unknown-linux-gnueabihf-dlltool
checking how to associate runtime and link libraries... printf %s\n
checking for armv6l-unknown-linux-gnueabihf-ar... armv6l-unknown-linux-gnueabihf-ar
checking for archiver @FILE support... @
checking for armv6l-unknown-linux-gnueabihf-strip... (cached) armv6l-unknown-linux-gnueabihf-strip
checking for armv6l-unknown-linux-gnueabihf-ranlib... armv6l-unknown-linux-gnueabihf-ranlib
checking command to parse armv6l-unknown-linux-gnueabihf-nm output from armv6l-unknown-linux-gnueabihf-gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/dd
checking how to truncate binary pipes... /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/dd bs=4096 count=1
checking for armv6l-unknown-linux-gnueabihf-mt... no
checking for mt... no
checking if : is a manifest tool... no
checking for dlfcn.h... yes
checking for objdir... .libs
checking if armv6l-unknown-linux-gnueabihf-gcc supports -fno-rtti -fno-exceptions... no
checking for armv6l-unknown-linux-gnueabihf-gcc option to produce PIC... -fPIC -DPIC
checking if armv6l-unknown-linux-gnueabihf-gcc PIC flag -fPIC -DPIC works... yes
checking if armv6l-unknown-linux-gnueabihf-gcc static flag -static works... no
checking if armv6l-unknown-linux-gnueabihf-gcc supports -c -o file.o... yes
checking if armv6l-unknown-linux-gnueabihf-gcc supports -c -o file.o... (cached) yes
checking whether the armv6l-unknown-linux-gnueabihf-gcc linker (armv6l-unknown-linux-gnueabihf-ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking whether __SUNPRO_C is declared... no
checking for build system executable suffix... no
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for ANSI C header files... (cached) yes
checking fcntl.h usability... yes
checking fcntl.h presence... yes
checking for fcntl.h... yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking for unistd.h... (cached) yes
checking sys/statvfs.h usability... yes
checking sys/statvfs.h presence... yes
checking for sys/statvfs.h... yes
checking sys/vfs.h usability... yes
checking sys/vfs.h presence... yes
checking for sys/vfs.h... yes
checking sys/statfs.h usability... yes
checking sys/statfs.h presence... yes
checking for sys/statfs.h... yes
checking sys/param.h usability... yes
checking sys/param.h presence... yes
checking for sys/param.h... yes
checking sys/mount.h usability... yes
checking sys/mount.h presence... yes
checking for sys/mount.h... yes
checking for stdint types... stdint.h (shortcircuit)
make use of stdint.h in src/fcstdint.h (assuming C99 compatible system)
checking for an ANSI C-conforming const... yes
checking for inline... inline
checking for flexible array members... yes
checking for pid_t... yes
checking for vprintf... yes
checking for _doprnt... no
checking for stdlib.h... (cached) yes
checking for unistd.h... (cached) yes
checking for sys/param.h... (cached) yes
checking for getpagesize... yes
checking for working mmap... no
checking for link... yes
checking for mkstemp... yes
checking for mkostemp... yes
checking for _mktemp_s... no
checking for mkdtemp... yes
checking for getopt... yes
checking for getopt_long... yes
checking for getprogname... no
checking for getexecname... no
checking for rand... yes
checking for random... yes
checking for lrand48... yes
checking for random_r... yes
checking for rand_r... yes
checking for readlink... yes
checking for fstatvfs... yes
checking for fstatfs... yes
checking for lstat... yes
checking for posix_fadvise in fcntl.h... fcntl.h
checking for struct stat.st_mtim... yes
checking for struct statvfs.f_basetype... no
checking for struct statvfs.f_fstypename... no
checking for struct statfs.f_flags... yes
checking for struct statfs.f_fstypename... no
checking for struct dirent.d_type... yes
checking The type of len parameter of gperf hash/lookup function... size_t
checking for FREETYPE... yes
checking for FT_Get_Next_Char... yes
checking for FT_Get_BDF_Property... yes
checking for FT_Get_PS_Font_Info... yes
checking for FT_Has_PS_Glyph_Names... yes
checking for FT_Get_X11_Font_Format... yes
checking for FT_Select_Size... yes
checking for FT_Bitmap_Size.y_ppem... yes
checking for TT_OS2.usLowerOpticalPointSize... yes
checking for TT_OS2.usUpperOpticalPointSize... yes
checking for EXPAT... yes
checking expat.h usability... yes
checking expat.h presence... yes
checking for expat.h... yes
checking for XML_SetDoctypeDeclHandler... yes
checking for Intel atomic primitives... true
checking for Solaris atomic operations... false
checking if compiler needs -Werror to reject unknown flags... no
checking for the pthreads library -lpthreads... no
checking whether pthreads work without any flags... no
checking whether pthreads work with -Kthread... no
checking whether pthreads work with -kthread... no
checking for the pthreads library -llthread... no
checking whether pthreads work with -pthread... yes
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking if more special flags are required for pthreads... no
checking for PTHREAD_PRIO_INHERIT... yes
checking for docbook2html... no
checking whether byte ordering is bigendian... no
checking size of void *... 4
checking alignment of double... 8
checking alignment of void *... 4
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating fontconfig/Makefile
config.status: creating fc-lang/Makefile
config.status: creating fc-glyphname/Makefile
config.status: creating fc-blanks/Makefile
config.status: creating fc-case/Makefile
config.status: creating src/Makefile
config.status: creating conf.d/Makefile
config.status: creating fc-cache/Makefile
config.status: creating fc-cat/Makefile
config.status: creating fc-list/Makefile
config.status: creating fc-match/Makefile
config.status: creating fc-pattern/Makefile
config.status: creating fc-query/Makefile
config.status: creating fc-scan/Makefile
config.status: creating fc-validate/Makefile
config.status: creating doc/Makefile
config.status: creating doc/version.sgml
config.status: creating test/Makefile
config.status: creating fontconfig.spec
config.status: creating fontconfig.pc
config.status: creating fontconfig-zip
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
config.status: executing src/fcstdint.h commands
config.status: creating src/fcstdint.h : _FONTCONFIG_SRC_FCSTDINT_H
building
build flags: -j8 -l8 SHELL=/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash
make  all-recursive
make[1]: Entering directory '/build/fontconfig-2.12.6'
Making all in fontconfig
make[2]: Entering directory '/build/fontconfig-2.12.6/fontconfig'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/build/fontconfig-2.12.6/fontconfig'
Making all in fc-blanks
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-blanks'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-blanks'
Making all in fc-case
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-case'
  GEN      fcalias.h
  GEN      fcaliastail.h
make  all-am
make[3]: Entering directory '/build/fontconfig-2.12.6/fc-case'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/build/fontconfig-2.12.6/fc-case'
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-case'
Making all in fc-lang
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-lang'
  GEN      fcalias.h
  GEN      fcaliastail.h
make  all-am
make[3]: Entering directory '/build/fontconfig-2.12.6/fc-lang'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/build/fontconfig-2.12.6/fc-lang'
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-lang'
Making all in fc-glyphname
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-glyphname'
  GEN      fcalias.h
  GEN      fcaliastail.h
make  all-am
make[3]: Entering directory '/build/fontconfig-2.12.6/fc-glyphname'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/build/fontconfig-2.12.6/fc-glyphname'
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-glyphname'
Making all in src
make[2]: Entering directory '/build/fontconfig-2.12.6/src'
  GEN      fcalias.h
  GEN      fcftalias.h
  GEN      stamp-fcstdint
  GEN      stamp-fcobjshash.gperf
make[3]: Entering directory '/build/fontconfig-2.12.6/src'
  GEN      stamp-fcobjshash.gperf
make[3]: Leaving directory '/build/fontconfig-2.12.6/src'
  GEN      fcobjshash.h
config.status: executing src/fcstdint.h commands
config.status: creating src/fcstdint.h : _FONTCONFIG_SRC_FCSTDINT_H
config.status: src/fcstdint.h is unchanged
make  all-am
make[3]: Entering directory '/build/fontconfig-2.12.6/src'
  CC       fcatomic.lo
  CC       fcblanks.lo
  CC       fccache.lo
  CC       fccfg.lo
  CC       fccharset.lo
  CC       fccompat.lo
  CC       fcdbg.lo
  CC       fcdefault.lo
  CC       fcdir.lo
  CC       fcformat.lo
  CC       fcfreetype.lo
fccfg.c: In function 'IA__FcConfigFilename':
fccfg.c:2145:37: warning: pointer targets in initialization differ in signedness [-Wpointer-sign]
      static const FcChar8 *cfPath = "/etc/fonts/2.11/fonts.conf";
                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
fccfg.c:2146:18: warning: pointer targets in passing argument 1 of 'access' differ in signedness [-Wpointer-sign]
      if (access (cfPath, R_OK) == 0)
                  ^~~~~~
In file included from fcint.h:43:0,
                 from fccfg.c:27:
/nix/store/nzlqkmjw6j1g0ihp8g0js4blpaj0lz65-armv6l-unknown-linux-gnueabihf-stage-final-gcc-debug-7.3.0/armv6l-unknown-linux-gnueabihf/sys-include/unistd.h:290:12: note: expected 'const char *' but argument is of type 'const FcChar8 * {aka const unsigned char *}'
 extern int access (const char *__name, int __type) __THROW __nonnull ((1));
            ^~~~~~
  CC       fcfs.lo
  CC       fcinit.lo
  CC       fclang.lo
  CC       fclist.lo
  CC       fcmatch.lo
  CC       fcmatrix.lo
  CC       fcname.lo
  CC       fcobjs.lo
  CC       fcpat.lo
  CC       fcrange.lo
  CC       fcserialize.lo
  CC       fcstat.lo
  CC       fcstr.lo
  CC       fcweight.lo
  CC       fcxml.lo
  CC       ftglue.lo
  CC       fcarch.o
  CCLD     fcarch
  CCLD     libfontconfig.la
make[3]: Leaving directory '/build/fontconfig-2.12.6/src'
make[2]: Leaving directory '/build/fontconfig-2.12.6/src'
Making all in fc-cache
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-cache'
  CC       fc-cache.o
  CCLD     fc-cache
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-cache'
Making all in fc-cat
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-cat'
  CC       fc-cat.o
  CCLD     fc-cat
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-cat'
Making all in fc-list
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-list'
  CC       fc-list.o
  CCLD     fc-list
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-list'
Making all in fc-match
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-match'
  CC       fc-match.o
  CCLD     fc-match
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-match'
Making all in fc-pattern
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-pattern'
  CC       fc-pattern.o
  CCLD     fc-pattern
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-pattern'
Making all in fc-query
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-query'
  CC       fc-query.o
  CCLD     fc-query
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-query'
Making all in fc-scan
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-scan'
  CC       fc-scan.o
  CCLD     fc-scan
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-scan'
Making all in fc-validate
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-validate'
  CC       fc-validate.o
  CCLD     fc-validate
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-validate'
Making all in conf.d
make[2]: Entering directory '/build/fontconfig-2.12.6/conf.d'
make  all-am
make[3]: Entering directory '/build/fontconfig-2.12.6/conf.d'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/build/fontconfig-2.12.6/conf.d'
make[2]: Leaving directory '/build/fontconfig-2.12.6/conf.d'
Making all in test
make[2]: Entering directory '/build/fontconfig-2.12.6/test'
  CC       test-pthread.o
  CC       test_bz89617-test-bz89617.o
  CC       test-bz131804.o
  CC       test-migration.o
  CC       test-bz96676.o
  CCLD     test-bz96676
  CCLD     test-bz89617
  CCLD     test-bz131804
  CCLD     test-pthread
  CCLD     test-migration
test-migration.o: In function `fc_mkdtemp':
/build/fontconfig-2.12.6/test/test-migration.c:44: warning: the use of `mktemp' is dangerous, better use `mkstemp' or `mkdtemp'
make[2]: Leaving directory '/build/fontconfig-2.12.6/test'
make[2]: Entering directory '/build/fontconfig-2.12.6'
make[2]: Leaving directory '/build/fontconfig-2.12.6'
make[1]: Leaving directory '/build/fontconfig-2.12.6'
installing
install flags: SHELL=/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash pkgconfigdir=/nix/store/53dabr0pzhxzia7m87flwf7sykv0n1d2-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-dev/lib/pkgconfig m4datadir=/nix/store/53dabr0pzhxzia7m87flwf7sykv0n1d2-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-dev/share/aclocal aclocaldir=/nix/store/53dabr0pzhxzia7m87flwf7sykv0n1d2-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-dev/share/aclocal fc_cachedir=\$\(TMPDIR\)/dummy RUN_FC_CACHE_TEST=false install
Making install in fontconfig
make[1]: Entering directory '/build/fontconfig-2.12.6/fontconfig'
make[2]: Entering directory '/build/fontconfig-2.12.6/fontconfig'
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/mkdir -p '/nix/store/53dabr0pzhxzia7m87flwf7sykv0n1d2-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-dev/include/fontconfig'
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c -m 644 fontconfig.h fcfreetype.h fcprivate.h '/nix/store/53dabr0pzhxzia7m87flwf7sykv0n1d2-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-dev/include/fontconfig'
make[2]: Leaving directory '/build/fontconfig-2.12.6/fontconfig'
make[1]: Leaving directory '/build/fontconfig-2.12.6/fontconfig'
Making install in fc-blanks
make[1]: Entering directory '/build/fontconfig-2.12.6/fc-blanks'
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-blanks'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-blanks'
make[1]: Leaving directory '/build/fontconfig-2.12.6/fc-blanks'
Making install in fc-case
make[1]: Entering directory '/build/fontconfig-2.12.6/fc-case'
make  install-am
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-case'
make[3]: Entering directory '/build/fontconfig-2.12.6/fc-case'
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/build/fontconfig-2.12.6/fc-case'
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-case'
make[1]: Leaving directory '/build/fontconfig-2.12.6/fc-case'
Making install in fc-lang
make[1]: Entering directory '/build/fontconfig-2.12.6/fc-lang'
make  install-am
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-lang'
make[3]: Entering directory '/build/fontconfig-2.12.6/fc-lang'
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/build/fontconfig-2.12.6/fc-lang'
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-lang'
make[1]: Leaving directory '/build/fontconfig-2.12.6/fc-lang'
Making install in fc-glyphname
make[1]: Entering directory '/build/fontconfig-2.12.6/fc-glyphname'
make  install-am
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-glyphname'
make[3]: Entering directory '/build/fontconfig-2.12.6/fc-glyphname'
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/build/fontconfig-2.12.6/fc-glyphname'
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-glyphname'
make[1]: Leaving directory '/build/fontconfig-2.12.6/fc-glyphname'
Making install in src
make[1]: Entering directory '/build/fontconfig-2.12.6/src'
make  install-am
make[2]: Entering directory '/build/fontconfig-2.12.6/src'
make[3]: Entering directory '/build/fontconfig-2.12.6/src'
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/mkdir -p '/nix/store/ybkppjj6knmh039yqszrzk5sggav5pfh-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-lib/lib'
 /nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash ../libtool   --mode=install /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c   libfontconfig.la '/nix/store/ybkppjj6knmh039yqszrzk5sggav5pfh-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-lib/lib'
libtool: install: /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c .libs/libfontconfig.so.1.10.1 /nix/store/ybkppjj6knmh039yqszrzk5sggav5pfh-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-lib/lib/libfontconfig.so.1.10.1
libtool: install: (cd /nix/store/ybkppjj6knmh039yqszrzk5sggav5pfh-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-lib/lib && { ln -s -f libfontconfig.so.1.10.1 libfontconfig.so.1 || { rm -f libfontconfig.so.1 && ln -s libfontconfig.so.1.10.1 libfontconfig.so.1; }; })
libtool: install: (cd /nix/store/ybkppjj6knmh039yqszrzk5sggav5pfh-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-lib/lib && { ln -s -f libfontconfig.so.1.10.1 libfontconfig.so || { rm -f libfontconfig.so && ln -s libfontconfig.so.1.10.1 libfontconfig.so; }; })
libtool: install: /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c .libs/libfontconfig.lai /nix/store/ybkppjj6knmh039yqszrzk5sggav5pfh-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-lib/lib/libfontconfig.la
libtool: finish: PATH="/nix/store/sbg7j9ghnhl3kiw5gck9khhr2wwd5y8f-pkg-config-0.29.2/bin:/nix/store/a4wm8ilnflrmgv05nqvk4j8jm33vnibm-gperf-3.1/bin:/nix/store/2x6iv4zw7d3if9i549kaw0y91g8d39iy-patchelf-0.9/bin:/nix/store/wvz8gp7bhwp572jy2w1n48n1rn8wdrw3-paxctl-0.9/bin:/nix/store/4gycj45jiflhyisf7qf15rpq6d0153vd-armv6l-unknown-linux-gnueabihf-stage-final-gcc-debug-wrapper-7.3.0/bin:/nix/store/nzlqkmjw6j1g0ihp8g0js4blpaj0lz65-armv6l-unknown-linux-gnueabihf-stage-final-gcc-debug-7.3.0/bin:/nix/store/5zmhq20anflnq8waljq3axga2hlfx8fk-glibc-2.27-armv6l-unknown-linux-gnueabihf-bin/bin:/nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin:/nix/store/gssms515kk01rh4f5x4id4fdi8f31j45-armv6l-unknown-linux-gnueabihf-binutils-wrapper-2.30/bin:/nix/store/1zib8a8fip6yagxpbmpbvkxqmz9nppjs-armv6l-unknown-linux-gnueabihf-binutils-2.30/bin:/nix/store/5zmhq20anflnq8waljq3axga2hlfx8fk-glibc-2.27-armv6l-unknown-linux-gnueabihf-bin/bin:/nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin:/nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin:/nix/store/y6lkznrphrb5q914my4cah6cnjcc7czw-findutils-4.6.0/bin:/nix/store/hjaa4gvr4hhhacy33l69cxk182jw36sv-diffutils-3.6/bin:/nix/store/zj5pg6bcab6b5wllj87bmws432gh4sm6-gnused-4.5/bin:/nix/store/a7pnidn0y95axmhhkpm3vh7ws54qa324-gnugrep-3.1/bin:/nix/store/h1z344s6hy8pj4qddnpkia8xwjbky48j-gawk-4.2.1/bin:/nix/store/y9nwn094yhwkg11pdl1w3427lyk9nvg3-gnutar-1.30/bin:/nix/store/gkzw2a5lygmjn7bxnj4sjr79ybg8ln47-gzip-1.9/bin:/nix/store/l2i9gmhz0rsi91mz4pvvvnvzkvi5wl6b-bzip2-1.0.6.0.1-bin/bin:/nix/store/fabhw7nzi5ij0ff3dljxnfnldgzrcqgv-gnumake-4.2.1/bin:/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin:/nix/store/biyl7z0380bq3xzahv1yxzcikck0j7nb-patch-2.7.6/bin:/nix/store/3530yjs5jpm2qic5f0n8kdr25kmd1ncs-xz-5.2.4-bin/bin:/sbin" ldconfig -n /nix/store/ybkppjj6knmh039yqszrzk5sggav5pfh-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-lib/lib
/build/fontconfig-2.12.6/libtool: line 1723: /nix/store/5zmhq20anflnq8waljq3axga2hlfx8fk-glibc-2.27-armv6l-unknown-linux-gnueabihf-bin/bin/ldconfig: cannot execute binary file: Exec format error
----------------------------------------------------------------------
Libraries have been installed in:
   /nix/store/ybkppjj6knmh039yqszrzk5sggav5pfh-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-lib/lib

If you ever happen to want to link against installed libraries
in a given directory, LIBDIR, you must either use libtool, and
specify the full pathname of the library, or use the '-LLIBDIR'
flag during linking and do at least one of the following:
   - add LIBDIR to the 'LD_LIBRARY_PATH' environment variable
     during execution
   - add LIBDIR to the 'LD_RUN_PATH' environment variable
     during linking
   - use the '-Wl,-rpath -Wl,LIBDIR' linker flag
   - have your system administrator run these commands:


See any operating system documentation about shared libraries for
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/build/fontconfig-2.12.6/src'
make[2]: Leaving directory '/build/fontconfig-2.12.6/src'
make[1]: Leaving directory '/build/fontconfig-2.12.6/src'
Making install in fc-cache
make[1]: Entering directory '/build/fontconfig-2.12.6/fc-cache'
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-cache'
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/mkdir -p '/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin'
  /nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash ../libtool   --mode=install /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c fc-cache '/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin'
libtool: install: /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c .libs/fc-cache /nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin/fc-cache
/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash /build/fontconfig-2.12.6/install-sh -d "/build/dummy"
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-cache'
make[1]: Leaving directory '/build/fontconfig-2.12.6/fc-cache'
Making install in fc-cat
make[1]: Entering directory '/build/fontconfig-2.12.6/fc-cat'
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-cat'
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/mkdir -p '/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin'
  /nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash ../libtool   --mode=install /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c fc-cat '/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin'
libtool: install: /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c .libs/fc-cat /nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin/fc-cat
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-cat'
make[1]: Leaving directory '/build/fontconfig-2.12.6/fc-cat'
Making install in fc-list
make[1]: Entering directory '/build/fontconfig-2.12.6/fc-list'
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-list'
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/mkdir -p '/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin'
  /nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash ../libtool   --mode=install /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c fc-list '/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin'
libtool: install: /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c .libs/fc-list /nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin/fc-list
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-list'
make[1]: Leaving directory '/build/fontconfig-2.12.6/fc-list'
Making install in fc-match
make[1]: Entering directory '/build/fontconfig-2.12.6/fc-match'
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-match'
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/mkdir -p '/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin'
  /nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash ../libtool   --mode=install /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c fc-match '/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin'
libtool: install: /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c .libs/fc-match /nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin/fc-match
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-match'
make[1]: Leaving directory '/build/fontconfig-2.12.6/fc-match'
Making install in fc-pattern
make[1]: Entering directory '/build/fontconfig-2.12.6/fc-pattern'
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-pattern'
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/mkdir -p '/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin'
  /nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash ../libtool   --mode=install /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c fc-pattern '/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin'
libtool: install: /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c .libs/fc-pattern /nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin/fc-pattern
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-pattern'
make[1]: Leaving directory '/build/fontconfig-2.12.6/fc-pattern'
Making install in fc-query
make[1]: Entering directory '/build/fontconfig-2.12.6/fc-query'
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-query'
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/mkdir -p '/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin'
  /nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash ../libtool   --mode=install /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c fc-query '/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin'
libtool: install: /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c .libs/fc-query /nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin/fc-query
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-query'
make[1]: Leaving directory '/build/fontconfig-2.12.6/fc-query'
Making install in fc-scan
make[1]: Entering directory '/build/fontconfig-2.12.6/fc-scan'
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-scan'
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/mkdir -p '/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin'
  /nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash ../libtool   --mode=install /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c fc-scan '/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin'
libtool: install: /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c .libs/fc-scan /nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin/fc-scan
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-scan'
make[1]: Leaving directory '/build/fontconfig-2.12.6/fc-scan'
Making install in fc-validate
make[1]: Entering directory '/build/fontconfig-2.12.6/fc-validate'
make[2]: Entering directory '/build/fontconfig-2.12.6/fc-validate'
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/mkdir -p '/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin'
  /nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash ../libtool   --mode=install /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c fc-validate '/nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin'
libtool: install: /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c .libs/fc-validate /nix/store/1rj18k9zp0hwqnb9bahhzd21x504480i-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-bin/bin/fc-validate
make[2]: Leaving directory '/build/fontconfig-2.12.6/fc-validate'
make[1]: Leaving directory '/build/fontconfig-2.12.6/fc-validate'
Making install in conf.d
make[1]: Entering directory '/build/fontconfig-2.12.6/conf.d'
make  install-am
make[2]: Entering directory '/build/fontconfig-2.12.6/conf.d'
make[3]: Entering directory '/build/fontconfig-2.12.6/conf.d'
make[3]: Nothing to be done for 'install-exec-am'.
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/mkdir -p '/nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/etc/fonts/conf.d'
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c -m 644 README '/nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/etc/fonts/conf.d'
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/mkdir -p '/nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail'
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c -m 644 10-autohint.conf 10-hinting-full.conf 10-hinting-medium.conf 10-hinting-none.conf 10-hinting-slight.conf 10-no-sub-pixel.conf 10-scale-bitmap-fonts.conf 10-sub-pixel-bgr.conf 10-sub-pixel-rgb.conf 10-sub-pixel-vbgr.conf 10-sub-pixel-vrgb.conf 10-unhinted.conf 11-lcdfilter-default.conf 11-lcdfilter-legacy.conf 11-lcdfilter-light.conf 20-unhint-small-vera.conf 25-unhint-nonlatin.conf 30-metric-aliases.conf 40-nonlatin.conf 45-generic.conf 45-latin.conf 49-sansserif.conf 50-user.conf 51-local.conf 60-generic.conf 60-latin.conf 65-fonts-persian.conf 65-khmer.conf 65-nonlatin.conf 69-unifont.conf 70-no-bitmaps.conf 70-yes-bitmaps.conf 80-delicious.conf 90-synthetic.conf '/nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail'
make  install-data-hook
make[4]: Entering directory '/build/fontconfig-2.12.6/conf.d'
mkdir -p /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/etc/fonts/conf.d
cd /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/etc/fonts/conf.d
rm -f 10-hinting-slight.conf; ln -s /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail/10-hinting-slight.conf .
rm -f 10-scale-bitmap-fonts.conf; ln -s /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail/10-scale-bitmap-fonts.conf .
rm -f 20-unhint-small-vera.conf; ln -s /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail/20-unhint-small-vera.conf .
rm -f 30-metric-aliases.conf; ln -s /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail/30-metric-aliases.conf .
rm -f 40-nonlatin.conf; ln -s /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail/40-nonlatin.conf .
rm -f 45-generic.conf; ln -s /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail/45-generic.conf .
rm -f 45-latin.conf; ln -s /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail/45-latin.conf .
rm -f 49-sansserif.conf; ln -s /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail/49-sansserif.conf .
rm -f 50-user.conf; ln -s /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail/50-user.conf .
rm -f 51-local.conf; ln -s /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail/51-local.conf .
rm -f 60-generic.conf; ln -s /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail/60-generic.conf .
rm -f 60-latin.conf; ln -s /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail/60-latin.conf .
rm -f 65-fonts-persian.conf; ln -s /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail/65-fonts-persian.conf .
rm -f 65-nonlatin.conf; ln -s /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail/65-nonlatin.conf .
rm -f 69-unifont.conf; ln -s /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail/69-unifont.conf .
rm -f 80-delicious.conf; ln -s /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail/80-delicious.conf .
rm -f 90-synthetic.conf; ln -s /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/fontconfig/conf.avail/90-synthetic.conf .
make[4]: Leaving directory '/build/fontconfig-2.12.6/conf.d'
make[3]: Leaving directory '/build/fontconfig-2.12.6/conf.d'
make[2]: Leaving directory '/build/fontconfig-2.12.6/conf.d'
make[1]: Leaving directory '/build/fontconfig-2.12.6/conf.d'
Making install in test
make[1]: Entering directory '/build/fontconfig-2.12.6/test'
make[2]: Entering directory '/build/fontconfig-2.12.6/test'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/fontconfig-2.12.6/test'
make[1]: Leaving directory '/build/fontconfig-2.12.6/test'
make[1]: Entering directory '/build/fontconfig-2.12.6'
make[2]: Entering directory '/build/fontconfig-2.12.6'
make[2]: Nothing to be done for 'install-exec-am'.
sed \
        -e 's,@FC_CACHEDIR\@,/var/cache/fontconfig,g' \
        -e 's,@FC_DEFAULT_FONTS\@,/nix/store/8gn2b5vvlazg608cj1y5l4igp9rckmnq-dejavu-fonts-minimal-2.37,g' \
        -e 's,@FC_FONTPATH\@,,g' \
        -e 's,@CONFIGDIR\@,conf.d,g' \
        -e 's,@PACKAGE\@,fontconfig,g' \
        -e 's,@VERSION\@,2.12.6,g' \
        ./fonts.conf.in > fonts.conf.tmp && \
mv fonts.conf.tmp fonts.conf
/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash /build/fontconfig-2.12.6/install-sh -d /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/etc/fonts /build/dummy
if [ -f /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/etc/fonts/fonts.conf ]; then \
  echo "backing up existing /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/etc/fonts/fonts.conf"; \
  mv /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/etc/fonts/fonts.conf /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/etc/fonts/fonts.conf.bak; \
fi
if [ -f ./fonts.conf ]; then \
  echo " /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c -m 644 ./fonts.conf /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/etc/fonts/fonts.conf"; \
  /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c -m 644 ./fonts.conf /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/etc/fonts/fonts.conf; \
else if [ -f fonts.conf ]; then \
  echo " /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c -m 644 fonts.conf /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/etc/fonts/fonts.conf"; \
  /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c -m 644 fonts.conf /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/etc/fonts/fonts.conf; \
fi; fi
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c -m 644 ./fonts.conf /nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/etc/fonts/fonts.conf
***
*** Warning: fonts.cache not built
***
*** Generate this file manually on host system using fc-cache
***
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/mkdir -p '/nix/store/53dabr0pzhxzia7m87flwf7sykv0n1d2-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-dev/lib/pkgconfig'
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c -m 644 fontconfig.pc '/nix/store/53dabr0pzhxzia7m87flwf7sykv0n1d2-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf-dev/lib/pkgconfig'
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/mkdir -p '/nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/xml/fontconfig'
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c -m 644 fonts.dtd '/nix/store/xv0z8w1kx76fk2wvcf53br8kbf407sgb-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf/share/xml/fontconfig'
make[2]: Leaving directory '/build/fontconfig-2.12.6'
make[1]: Leaving directory '/build/fontconfig-2.12.6'
/nix/store/mzv8xajq1p8wydd0mvjd7vrjygmbfbsy-stdenv-linux/setup: line 100: /nix/store/5d2hqsncadzb3l3rdmhs5pjqg8y4q13y-libxslt-1.1.32-armv6l-unknown-linux-gnueabihf-bin/bin/xsltproc: cannot execute binary file: Exec format error
builder for '/nix/store/7cphhm9lvy5y9v53wn7rbchq14yrcfhk-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf.drv' failed with exit code 126
error: build of '/nix/store/7cphhm9lvy5y9v53wn7rbchq14yrcfhk-fontconfig-2.12.6-armv6l-unknown-linux-gnueabihf.drv' failed
```
### Steps to reproduce
```
$ cat ./font-config.sh
#!/bin/sh
nix-build -I nixpkgs=/home/void/nixpkgs.orig -E 'let t1 = import <nixpkgs> {}; in let pkgs = import <nixpkgs> { crossSystem = t1.lib.systems.examples.raspberryPi // { system = "armv6l-linux"; }; }; in pkgs.fontconfig '

```
ping @exarkun

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50801
