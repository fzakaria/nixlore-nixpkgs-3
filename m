From: "jackrsteiner" <jackrsteiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: json-glib-1.2.0 not installing on Darwin
Date: Thu, 30 Jun 2016 05:42:25 +0000
Message-ID: <16615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16615
X-GitHub-Login: jackrsteiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to install json-glib-1.2.0 (and also older version json-glib-1.0.2), fails with:

```
$ nix-env -i "json-glib-1.2.0"
installing ‘json-glib-1.2.0’
these derivations will be built:
  /nix/store/4czzz0vn1gm1agxv2zsmpdp9flwpgz9n-json-glib-1.2.0.drv
building path(s) ‘/nix/store/1a4v0pdhaa5r5da66wmidr7f1m6716yg-json-glib-1.2.0’
unpacking sources
unpacking source archive /nix/store/6vn2s69aas56cnx0c223fz1kw7ni691v-json-glib-1.2.0.tar.xz
source root is json-glib-1.2.0
setting SOURCE_DATE_EPOCH to timestamp 1458663264 of file json-glib-1.2.0/po/zh_TW.po
patching sources
configuring
fixing libtool script ./build/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/1a4v0pdhaa5r5da66wmidr7f1m6716yg-json-glib-1.2.0  
checking for a BSD-compatible install... /nix/store/kshydzblaqjxqdmx61hpm2xl811raknb-coreutils-8.25/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/kshydzblaqjxqdmx61hpm2xl811raknb-coreutils-8.25/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether UID '501' is supported by ustar format... yes
checking whether GID '20' is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking whether make supports nested variables... (cached) yes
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
checking for pkg-config... /nix/store/jz6w0wyyirlafjrj00j4s6hzgb0j46jg-pkg-config-0.29/bin/pkg-config
checking pkg-config is at least version 0.16... yes
checking for GLIB - version >= 2.0.0... yes (version 2.48.0)
checking build system type... x86_64-apple-darwin15.4.0
checking host system type... x86_64-apple-darwin15.4.0
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/hncjxdalr9lfx49mbs3kp1p6f0kmhq3a-gnused-4.2.2/bin/sed
checking for grep that handles long lines and -e... /nix/store/ddplb8gc2lndmqvqmsanvn1flqfdamng-gnugrep-2.22/bin/grep
checking for egrep... /nix/store/ddplb8gc2lndmqvqmsanvn1flqfdamng-gnugrep-2.22/bin/grep -E
checking for fgrep... /nix/store/ddplb8gc2lndmqvqmsanvn1flqfdamng-gnugrep-2.22/bin/grep -F
checking for ld used by clang... /nix/store/hswsdaxabvxj4nvlcnl6dxhmsxl7d80c-clang-wrapper-3.7.1/bin/ld
checking if the linker (/nix/store/hswsdaxabvxj4nvlcnl6dxhmsxl7d80c-clang-wrapper-3.7.1/bin/ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... /nix/store/shgq0ci2b3x36bzgizg1dz2j6fgh16wj-cctools-binutils-darwin/bin/nm
checking the name lister (/nix/store/shgq0ci2b3x36bzgizg1dz2j6fgh16wj-cctools-binutils-darwin/bin/nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 196608
checking how to convert x86_64-apple-darwin15.4.0 file names to x86_64-apple-darwin15.4.0 format... func_convert_file_noop
checking how to convert x86_64-apple-darwin15.4.0 file names to toolchain format... func_convert_file_noop
checking for /nix/store/hswsdaxabvxj4nvlcnl6dxhmsxl7d80c-clang-wrapper-3.7.1/bin/ld option to reload object files... -r
checking for objdump... no
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for ar... ar
checking for archiver @FILE support... no
checking for strip... strip
checking for ranlib... ranlib
checking command to parse /nix/store/shgq0ci2b3x36bzgizg1dz2j6fgh16wj-cctools-binutils-darwin/bin/nm output from clang object... ok
checking for sysroot... no
checking for a working dd... /nix/store/kshydzblaqjxqdmx61hpm2xl811raknb-coreutils-8.25/bin/dd
checking how to truncate binary pipes... /nix/store/kshydzblaqjxqdmx61hpm2xl811raknb-coreutils-8.25/bin/dd bs=4096 count=1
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
checking whether the clang linker (/nix/store/hswsdaxabvxj4nvlcnl6dxhmsxl7d80c-clang-wrapper-3.7.1/bin/ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin15.4.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking if building for some Win32 platform... no
checking for -Bsymbolic-functions linker flag... no
checking for -fvisibility=hidden compiler flag... no
checking for JSON... yes
checking for gtk-doc... no
configure: WARNING:
  You will not be able to create source packages with 'make dist'
  because gtk-doc >= 1.20 is not found.
checking for gtkdoc-check... no
checking for gtkdoc-check... no
checking for gtkdoc-rebase... no
checking for gtkdoc-mkpdf... no
checking whether to build gtk-doc documentation... no
checking for GTKDOC_DEPS... yes
checking for xsltproc... no
checking for XML catalog (/etc/xml/catalog)... not found
checking for xmlcatalog... no
checking whether to generate man pages... no
checking for gobject-introspection... yes
checking whether NLS is requested... yes
checking for msgfmt... /nix/store/vd5cpqx95r3xr9wsmaldlc69svn31rk7-gettext-0.19.7/bin/msgfmt
checking for gmsgfmt... /nix/store/vd5cpqx95r3xr9wsmaldlc69svn31rk7-gettext-0.19.7/bin/msgfmt
checking for xgettext... /nix/store/vd5cpqx95r3xr9wsmaldlc69svn31rk7-gettext-0.19.7/bin/xgettext
checking for msgmerge... /nix/store/vd5cpqx95r3xr9wsmaldlc69svn31rk7-gettext-0.19.7/bin/msgmerge
checking for ld used by GCC... /nix/store/hswsdaxabvxj4nvlcnl6dxhmsxl7d80c-clang-wrapper-3.7.1/bin/ld
checking if the linker (/nix/store/hswsdaxabvxj4nvlcnl6dxhmsxl7d80c-clang-wrapper-3.7.1/bin/ld) is GNU ld... no
checking for shared library run path origin... done
checking for CFPreferencesCopyAppValue... yes
checking for CFLocaleCopyCurrent... yes
checking for GNU gettext in libc... no
checking for iconv... yes
checking for working iconv... yes
checking how to link with libiconv... -liconv
checking for GNU gettext in libintl... yes
checking whether to use NLS... yes
checking where the gettext function comes from... external libintl
checking how to link with libintl... -lintl -Wl,-framework -Wl,CoreFoundation
checking for linguas... as bg bn_IN bs ca ca@valencia cs da de el en_GB eo es et eu fr fur gl he hi hu id it ja ko ky lt lv ml nb oc or pa pl pt pt_BR ro ru sk sl sr sr@latin sv te tg tr ug uk vi zh_CN zh_HK zh_TW 
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating build/Makefile
config.status: creating build/autotools/Makefile
config.status: creating build/win32/Makefile
config.status: creating build/win32/config.h.win32
config.status: creating build/win32/vs9/Makefile
config.status: creating build/win32/vs10/Makefile
config.status: creating json-glib/Makefile
config.status: creating json-glib/json-glib.pc
config.status: creating json-glib/json-version.h
config.status: creating json-glib/tests/Makefile
config.status: creating doc/Makefile
config.status: creating doc/reference/Makefile
config.status: creating doc/reference/version.xml
config.status: creating po/Makefile.in
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
config.status: executing po-directories commands
config.status: creating po/POTFILES
config.status: creating po/Makefile

 Json-GLib - 1.2.0 (release)

 • Prefix: /nix/store/1a4v0pdhaa5r5da66wmidr7f1m6716yg-json-glib-1.2.0

 • Debug level: minimum
 • Compiler flags: -g -O2 

 • API reference: no
 • Manual pages: no

 • Install tests: 
 • Build introspection data: yes
 • Enable test coverage: no

building
make flags: SHELL=/nix/store/pqkmz8xbf1xg40dbr79rkcmcqcmx8hhf-bash-4.3-p42/bin/bash    
make  all-recursive
make[1]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-json-glib-1.2.0.drv-0/json-glib-1.2.0'
Making all in json-glib
make[2]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-json-glib-1.2.0.drv-0/json-glib-1.2.0/json-glib'
  GEN      stamp-enum-types
  GEN      stamp-marshal
make  all-recursive
make[3]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-json-glib-1.2.0.drv-0/json-glib-1.2.0/json-glib'
Making all in .
make[4]: Entering directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-json-glib-1.2.0.drv-0/json-glib-1.2.0/json-glib'
  CC       libjson_glib_1_0_la-json-array.lo
  CC       libjson_glib_1_0_la-json-builder.lo
  CC       libjson_glib_1_0_la-json-debug.lo
  CC       libjson_glib_1_0_la-json-gboxed.lo
  CC       libjson_glib_1_0_la-json-generator.lo
  CC       libjson_glib_1_0_la-json-gobject.lo
  CC       libjson_glib_1_0_la-json-gvariant.lo
  CC       libjson_glib_1_0_la-json-node.lo
  CC       libjson_glib_1_0_la-json-object.lo
  CC       libjson_glib_1_0_la-json-parser.lo
  CC       libjson_glib_1_0_la-json-path.lo
  CC       libjson_glib_1_0_la-json-reader.lo
  CC       libjson_glib_1_0_la-json-scanner.lo
  CC       libjson_glib_1_0_la-json-serializable.lo
  CC       libjson_glib_1_0_la-json-utils.lo
  CC       libjson_glib_1_0_la-json-value.lo
  CC       libjson_glib_1_0_la-json-enum-types.lo
  CC       libjson_glib_1_0_la-json-marshal.lo
  CCLD     libjson-glib-1.0.la
clang-3.7: warning: argument unused during compilation: '-pthread'
  CC       json_glib_validate-json-glib-validate.o
  CCLD     json-glib-validate
clang-3.7: warning: argument unused during compilation: '-pthread'
Undefined symbols for architecture x86_64:
  "_libintl_bind_textdomain_codeset", referenced from:
      _main in json_glib_validate-json-glib-validate.o
  "_libintl_bindtextdomain", referenced from:
      _main in json_glib_validate-json-glib-validate.o
  "_libintl_gettext", referenced from:
      _main in json_glib_validate-json-glib-validate.o
  "_libintl_setlocale", referenced from:
      _main in json_glib_validate-json-glib-validate.o
  "_libintl_textdomain", referenced from:
      _main in json_glib_validate-json-glib-validate.o
ld: symbol(s) not found for architecture x86_64
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
Makefile:800: recipe for target 'json-glib-validate' failed
make[4]: *** [json-glib-validate] Error 1
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-json-glib-1.2.0.drv-0/json-glib-1.2.0/json-glib'
Makefile:1105: recipe for target 'all-recursive' failed
make[3]: *** [all-recursive] Error 1
make[3]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-json-glib-1.2.0.drv-0/json-glib-1.2.0/json-glib'
Makefile:669: recipe for target 'all' failed
make[2]: *** [all] Error 2
make[2]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-json-glib-1.2.0.drv-0/json-glib-1.2.0/json-glib'
Makefile:482: recipe for target 'all-recursive' failed
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-json-glib-1.2.0.drv-0/json-glib-1.2.0'
Makefile:414: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/4czzz0vn1gm1agxv2zsmpdp9flwpgz9n-json-glib-1.2.0.drv’ failed with exit code 2
error: build of ‘/nix/store/4czzz0vn1gm1agxv2zsmpdp9flwpgz9n-json-glib-1.2.0.drv’ failed
```
### Steps to reproduce

On a mac:
nix-env -i "json-glib-1.2.0"
## Technical details
- System: OS X: 10.11.4
- Nix version: (Nix) 1.11.2
- Nixpkgs version: 16.09pre83147.df89584

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16615
