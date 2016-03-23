From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobjectIntrospection: fix darwin build
Date: Wed, 23 Mar 2016 17:15:30 +0000
Message-ID: <14134.c200447777@nixpkgs.nixlore.dev>
In-Reply-To: <14134@nixpkgs.nixlore.dev>
References: <14134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14134#issuecomment-200447777
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jhrr happy to help!

For clarity, does the build fail in the same way after a fresj nix-channel
--update? My first suspicion is that your channel is currently from before
this package was disabled, instead of after it was fixed last night.

On Wednesday, March 23, 2016, jhrr notifications@github.com wrote:

> Just to note, thanks a million for this fix, it's solved a few things that
> were really holding me back and I couldn't see how to fix, but I think
> there might still be lingering issues around the place; for example, trying
> to install Racket I get a very similar error...
>
> installing ‘racket-6.3’
> these derivations will be built:
>   /nix/store/9g723syny296syzyxrgy2zhk8d0mmv16-gobject-introspection-1.46.0.drv
>   /nix/store/drsprbnds9rgglvsgvg8i4r2df90clh2-pango-1.38.1.drv
>   /nix/store/ivjrfigc0rk2r1px09gfaqz5fpzrllcg-atk-2.18.0.drv
>   /nix/store/msg12x1la2wbg2p6zimzplrsy5kfkl90-jasper-1.900.1.drv
>   /nix/store/x6cw1bzfxfhh7lirbi94sajz53684dya-gdk-pixbuf-2.32.3.drv
>   /nix/store/3h6vb6p3dafc4fhdlmz3sif7yqkgd9xi-gtk+-2.24.29.drv
>   /nix/store/knrhji2l84z1b9d367ky1gncybfdigyv-racket-6.3.drv
> building path(s) ‘/nix/store/aisr2wngdxvdx9x0j51vc9zgyabxsd3p-gobject-introspection-1.46.0’
> unpacking sources
> unpacking source archive /nix/store/mrx7cg2sm08lz8pr782afw2hifilk1a2-gobject-introspection-1.46.0.tar.xz
> source root is gobject-introspection-1.46.0
> setting SOURCE_DATE_EPOCH to timestamp 1442921244 of file gobject-introspection-1.46.0/docs/reference/html/up.png
> patching sources
> applying patch /nix/store/q2igjym41h0ldw329y64dhpb7f921xak-absolute_shlib_path.patch
> patching file giscanner/utils.py
> Hunk #1 succeeded at 109 (offset -1 lines).
> configuring
> fixing libtool script ./build-aux/ltmain.sh
> configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/aisr2wngdxvdx9x0j51vc9zgyabxsd3p-gobject-introspection-1.46.0 --disable-tests
> configure: WARNING: unrecognized options: --disable-tests
> checking for a BSD-compatible install... /nix/store/rznhi2hyzcgckk7yb2662lr57sb906ps-coreutils-8.24/bin/install -c
> checking whether build environment is sane... yes
> checking for a thread-safe mkdir -p... /nix/store/rznhi2hyzcgckk7yb2662lr57sb906ps-coreutils-8.24/bin/mkdir -p
> checking for gawk... gawk
> checking whether make sets $(MAKE)... yes
> checking whether make supports nested variables... yes
> checking whether UID '502' is supported by ustar format... yes
> checking whether GID '20' is supported by ustar format... yes
> checking how to create a ustar tar archive... gnutar
> checking whether to enable maintainer-specific portions of Makefiles... yes
> checking whether make supports nested variables... (cached) yes
> checking build system type... x86_64-apple-darwin15.3.0
> checking host system type... x86_64-apple-darwin15.3.0
> checking for gcc... clang
> checking whether the C compiler works... yes
> checking for C compiler default output file name... a.out
> checking for suffix of executables...
> checking whether we are cross compiling... no
> checking for suffix of object files... o
> checking whether we are using the GNU C compiler... yes
> checking whether clang accepts -g... yes
> checking for clang option to accept ISO C89... none needed
> checking whether clang understands -c and -o together... yes
> checking for style of include used by make... GNU
> checking dependency style of clang... none
> checking how to print strings... printf
> checking for a sed that does not truncate output... /nix/store/2x4klqvqh6b9gqvif9gkh205blnrxv2l-gnused-4.2.2/bin/sed
> checking for grep that handles long lines and -e... /nix/store/4blpcy1ar2yq6qv3fzz91cdvzsgnp23q-gnugrep-2.22/bin/grep
> checking for egrep... /nix/store/4blpcy1ar2yq6qv3fzz91cdvzsgnp23q-gnugrep-2.22/bin/grep -E
> checking for fgrep... /nix/store/4blpcy1ar2yq6qv3fzz91cdvzsgnp23q-gnugrep-2.22/bin/grep -F
> checking for ld used by clang... /nix/store/cazk1ri41prggxns8mvs5nschrq3mz6p-clang-wrapper-3.7.1/bin/ld
> checking if the linker (/nix/store/cazk1ri41prggxns8mvs5nschrq3mz6p-clang-wrapper-3.7.1/bin/ld) is GNU ld... no
> checking for BSD- or MS-compatible name lister (nm)... /nix/store/scw8qcqjzqa0gn7vwng5k5fcms4bsmda-cctools-binutils-darwin/bin/nm
> checking the name lister (/nix/store/scw8qcqjzqa0gn7vwng5k5fcms4bsmda-cctools-binutils-darwin/bin/nm) interface... BSD nm
> checking whether ln -s works... yes
> checking the maximum length of command line arguments... 196608
> checking whether the shell understands some XSI constructs... yes
> checking whether the shell understands "+="... yes
> checking how to convert x86_64-apple-darwin15.3.0 file names to x86_64-apple-darwin15.3.0 format... func_convert_file_noop
> checking how to convert x86_64-apple-darwin15.3.0 file names to toolchain format... func_convert_file_noop
> checking for /nix/store/cazk1ri41prggxns8mvs5nschrq3mz6p-clang-wrapper-3.7.1/bin/ld option to reload object files... -r
> checking for objdump... no
> checking how to recognize dependent libraries... pass_all
> checking for dlltool... no
> checking how to associate runtime and link libraries... printf %s\n
> checking for ar... ar
> checking for archiver @FILE support... no
> checking for strip... strip
> checking for ranlib... ranlib
> checking command to parse /nix/store/scw8qcqjzqa0gn7vwng5k5fcms4bsmda-cctools-binutils-darwin/bin/nm output from clang object... ok
> checking for sysroot... no
> checking for mt... no
> checking if : is a manifest tool... no
> checking for dsymutil... dsymutil
> checking for nmedit... no
> checking for lipo... lipo
> checking for otool... otool
> checking for otool64... no
> checking for -single_module linker flag... yes
> checking for -exported_symbols_list linker flag... yes
> checking for -force_load linker flag... yes
> checking how to run the C preprocessor... clang -E
> checking for ANSI C header files... yes
> checking for sys/types.h... yes
> checking for sys/stat.h... yes
> checking for stdlib.h... yes
> checking for string.h... yes
> checking for memory.h... yes
> checking for strings.h... yes
> checking for inttypes.h... yes
> checking for stdint.h... yes
> checking for unistd.h... yes
> checking for dlfcn.h... yes
> checking for objdir... .libs
> checking if clang supports -fno-rtti -fno-exceptions... yes
> checking for clang option to produce PIC... -fno-common -DPIC
> checking if clang PIC flag -fno-common -DPIC works... yes
> checking if clang static flag -static works... no
> checking if clang supports -c -o file.o... yes
> checking if clang supports -c -o file.o... (cached) yes
> checking whether the clang linker (/nix/store/cazk1ri41prggxns8mvs5nschrq3mz6p-clang-wrapper-3.7.1/bin/ld) supports shared libraries... yes
> checking dynamic linker characteristics... darwin15.3.0 dyld
> checking how to hardcode library paths into programs... immediate
> checking whether stripping libraries is possible... yes
> checking if libtool supports shared libraries... yes
> checking whether to build shared libraries... yes
> checking whether to build static libraries... no
> checking for pkg-config... /nix/store/4mfhwx0sx9bxv9ij13rr1kq9wqc2nba9-pkg-config-0.29/bin/pkg-config
> checking pkg-config is at least version 0.9.0... yes
> checking for flex... flex
> checking lex output file root... lex.yy
> checking lex library... -lfl
> checking whether yytext is a pointer... yes
> checking for bison... bison -y
> checking for dlopen in -ldl... yes
> checking for the suffix of shared libraries... .dylib
> checking for GLIB... yes
> checking for GOBJECT... yes
> checking for GMODULE... yes
> checking for GIO... yes
> checking for GIO_UNIX... yes
> checking for CAIRO... no
> checking for SCANNER... yes
> checking for FFI... yes
> checking size of char... 1
> checking size of short... 2
> checking size of int... 4
> checking size of long... 8
> checking for GIREPO... yes
> checking for gtk-doc... no
> configure: WARNING:
>   You will not be able to create source packages with 'make dist'
>   because gtk-doc >= 1.19 is not found.
> checking for gtkdoc-check... no
> checking for gtkdoc-check... no
> checking for gtkdoc-rebase... no
> checking for gtkdoc-mkpdf... no
> checking whether to build gtk-doc documentation... no
> checking for GTKDOC_DEPS... yes
> checking for ANSI C header files... (cached) yes
> checking fcntl.h usability... yes
> checking fcntl.h presence... yes
> checking for fcntl.h... yes
> checking for stdlib.h... (cached) yes
> checking for string.h... (cached) yes
> checking for an ANSI C-conforming const... yes
> checking for working strtod... yes
> checking for memchr... yes
> checking for strchr... yes
> checking for strspn... yes
> checking for strstr... yes
> checking for strtol... yes
> checking for strtoull... yes
> checking for backtrace... yes
> checking for backtrace_symbols... yes
> checking for a Python interpreter with version >= 2.7... python
> checking for python... /nix/store/6znjvqz144m4077w6qvnj1gl7hglpa5k-python-2.7.11/bin/python
> checking for python version... 2.7
> checking for python platform... darwin
> checking for python script directory... ${prefix}/lib/python2.7/site-packages
> checking for python extension module directory... ${exec_prefix}/lib/python2.7/site-packages
> checking for headers required to compile python extensions... found
> checking for python module mako... no
> checking for glib source directory to use for documentation...
> checking for -fvisibility=hidden compiler flag... no
> checking for -Bsymbolic-functions linker flag... no
> checking that generated files are newer than configure... done
> configure: creating ./config.status
> config.status: creating Makefile
> config.status: creating tests/Makefile
> config.status: creating tests/offsets/Makefile
> config.status: creating tests/scanner/Makefile
> config.status: creating tests/scanner/annotationparser/Makefile
> config.status: creating tests/repository/Makefile
> config.status: creating tests/warn/Makefile
> config.status: creating docs/Makefile
> config.status: creating docs/reference/Makefile
> config.status: creating docs/reference/version.xml
> config.status: creating gobject-introspection-1.0.pc
> config.status: creating gobject-introspection-no-export-1.0.pc
> config.status: creating config.h.win32
> config.status: creating build/Makefile
> config.status: creating build/win32/Makefile
> config.status: creating build/win32/vs9/Makefile
> config.status: creating build/win32/vs10/Makefile
> config.status: creating build/win32/vs11/Makefile
> config.status: creating build/win32/vs12/Makefile
> config.status: creating config.h
> config.status: executing depfiles commands
> config.status: executing libtool commands
> configure: WARNING: unrecognized options: --disable-tests
> building
> make flags: SHELL=/nix/store/8m9j9nzm9kjasvw6ipa55vxr6i0rhvvd-bash-4.3-p42/bin/bash
> [ -d gir ] || /nix/store/rznhi2hyzcgckk7yb2662lr57sb906ps-coreutils-8.24/bin/mkdir -p gir ; \
> sed \
> -e s,%CAIRO_SHARED_LIBRARY%,libcairo-gobject.2.dylib, \
> -e s,%CAIRO_GIR_PACKAGE%,cairo-gobject, \
> < gir/cairo-1.0.gir.in > gir/cairo-1.0.gir.tmp && mv gir/cairo-1.0.gir.tmp gir/cairo-1.0.gir
> make  all-recursive
> make[1]: Entering directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-gobject-introspection-1.46.0.drv-0/gobject-introspection-1.46.0'
> Making all in .
> make[2]: Entering directory '/private/var/folders/cj/hh4vtmvd0fl5nd_h9d94fdsh0000gp/T/nix-build-gobject-introspection-1.46.0.drv-0/gobject-introspection-1.46.0'
>   CC       libgirepository_1_0_la-gdump.lo
>   CC       libgirepository_1_0_la-giarginfo.lo
> girepository/giarginfo.c:68:10: warning: cast from 'guchar _' (aka 'unsigned char *') to 'ArgBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ArgBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giarginfo.c:96:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ArgBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ArgBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giarginfo.c:121:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ArgBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ArgBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giarginfo.c:144:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ArgBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ArgBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giarginfo.c:170:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ArgBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ArgBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giarginfo.c:193:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ArgBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ArgBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giarginfo.c:216:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ArgBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ArgBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giarginfo.c:246:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ArgBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ArgBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giarginfo.c:269:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ArgBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ArgBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giarginfo.c:292:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ArgBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ArgBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 10 warnings generated.
>   CC       libgirepository_1_0_la-gibaseinfo.lo
> girepository/gibaseinfo.c:162:26: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SimpleTypeBlob *' (aka 'union _SimpleTypeBlob *') increases required alignment from 1 to 4 [-Wcast-align]
>   SimpleTypeBlob *type = (SimpleTypeBlob *)&typelib->data[offset];
>                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gibaseinfo.c:175:26: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SimpleTypeBlob *' (aka 'union _SimpleTypeBlob *') increases required alignment from 1 to 4 [-Wcast-align]
>   SimpleTypeBlob *type = (SimpleTypeBlob *)&typelib->data[offset];
>                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gibaseinfo.c:319:28: warning: cast from 'guchar *' (aka 'unsigned char *') to 'CommonBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>         CommonBlob *blob = (CommonBlob *)&rinfo->typelib->data[rinfo->offset];
>                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gibaseinfo.c:327:27: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ValueBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>         ValueBlob *blob = (ValueBlob *)&rinfo->typelib->data[rinfo->offset];
>                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gibaseinfo.c:335:28: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SignalBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>         SignalBlob *blob = (SignalBlob *)&rinfo->typelib->data[rinfo->offset];
>                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gibaseinfo.c:343:30: warning: cast from 'guchar *' (aka 'unsigned char *') to 'PropertyBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>         PropertyBlob *blob = (PropertyBlob *)&rinfo->typelib->data[rinfo->offset];
>                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gibaseinfo.c:351:27: warning: cast from 'guchar *' (aka 'unsigned char *') to 'VFuncBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>         VFuncBlob *blob = (VFuncBlob *)&rinfo->typelib->data[rinfo->offset];
>                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gibaseinfo.c:359:27: warning: cast from 'guchar *' (aka 'unsigned char *') to 'FieldBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>         FieldBlob *blob = (FieldBlob *)&rinfo->typelib->data[rinfo->offset];
>                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gibaseinfo.c:367:25: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ArgBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>         ArgBlob *blob = (ArgBlob *)&rinfo->typelib->data[rinfo->offset];
>                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gibaseinfo.c:400:20: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   Header *header = (Header *)rinfo->typelib->data;
>                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gibaseinfo.c:440:28: warning: cast from 'guchar *' (aka 'unsigned char *') to 'CommonBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>         CommonBlob *blob = (CommonBlob *)&rinfo->typelib->data[rinfo->offset];
>                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gibaseinfo.c:448:27: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ValueBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>         ValueBlob *blob = (ValueBlob *)&rinfo->typelib->data[rinfo->offset];
>                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gibaseinfo.c:456:28: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SignalBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>         SignalBlob *blob = (SignalBlob *)&rinfo->typelib->data[rinfo->offset];
>                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gibaseinfo.c:464:30: warning: cast from 'guchar *' (aka 'unsigned char *') to 'PropertyBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>         PropertyBlob *blob = (PropertyBlob *)&rinfo->typelib->data[rinfo->offset];
>                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gibaseinfo.c:535:20: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   Header *header = (Header *)rinfo->typelib->data;
>                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gibaseinfo.c:540:11: warning: cast from 'guchar *' (aka 'unsigned char *') to 'AttributeBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   first = (AttributeBlob *) &rinfo->typelib->data[header->attributes];
>           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gibaseinfo.c:601:20: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   Header *header = (Header *)rinfo->typelib->data;
>                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gibaseinfo.c:604:11: warning: cast from 'guchar *' (aka 'unsigned char *') to 'AttributeBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   after = (AttributeBlob *) &rinfo->typelib->data[header->attributes +
>           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 18 warnings generated.
>   CC       libgirepository_1_0_la-gicallableinfo.lo
> girepository/gicallableinfo.c:82:13: warning: cast from 'guchar *' (aka 'unsigned char *') to 'guint32 *' (aka 'unsigned int *') increases required alignment from 1 to 4 [-Wcast-align]
>     return *(guint32 *)&rinfo->typelib->data[rinfo->offset + sigoff];
>             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gicallableinfo.c:101:15: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SignatureBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   signature = (SignatureBlob *)&rinfo->typelib->data[signature_offset (info)];
>               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gicallableinfo.c:114:14: warning: cast from 'guchar *' (aka 'unsigned char *') to 'FunctionBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>       blob = (FunctionBlob *)&rinfo->typelib->data[rinfo->offset];
>              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gicallableinfo.c:120:14: warning: cast from 'guchar *' (aka 'unsigned char *') to 'VFuncBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>       blob = (VFuncBlob *)&rinfo->typelib->data[rinfo->offset];
>              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gicallableinfo.c:156:14: warning: cast from 'guchar *' (aka 'unsigned char *') to 'FunctionBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>       blob = (FunctionBlob *)&rinfo->typelib->data[rinfo->offset];
>              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gicallableinfo.c:236:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SignatureBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (SignatureBlob *)&rinfo->typelib->data[signature_offset (info)];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gicallableinfo.c:258:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SignatureBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (SignatureBlob *)&rinfo->typelib->data[signature_offset (info)];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gicallableinfo.c:281:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SignatureBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (SignatureBlob *)&rinfo->typelib->data[signature_offset (info)];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gicallableinfo.c:309:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SignatureBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (SignatureBlob *)&rinfo->typelib->data[signature_offset (info)];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gicallableinfo.c:336:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SignatureBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (SignatureBlob *)&rinfo->typelib->data[offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gicallableinfo.c:363:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)rinfo->typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gicallableinfo.c:394:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)rinfo->typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gicallableinfo.c:450:20: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   Header *header = (Header *)rinfo->typelib->data;
>                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gicallableinfo.c:454:11: warning: cast from 'guchar *' (aka 'unsigned char *') to 'AttributeBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   after = (AttributeBlob *) &rinfo->typelib->data[header->attributes +
>           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 14 warnings generated.
>   CC       libgirepository_1_0_la-giconstantinfo.lo
> girepository/giconstantinfo.c:93:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ConstantBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ConstantBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giconstantinfo.c:125:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ConstantBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ConstantBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giconstantinfo.c:137:28: warning: cast from 'guchar *' (aka 'unsigned char *') to 'gboolean *' (aka 'int *') increases required alignment from 1 to 4 [-Wcast-align]
>               value->v_boolean = *(gboolean_)&rinfo->typelib->data[blob->offset];
>                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giconstantinfo.c:146:26: warning: cast from 'guchar _' (aka 'unsigned char *') to 'gint16 *' (aka 'short *') increases required alignment from 1 to 2 [-Wcast-align]
>               value->v_int16 = *(gint16_)&rinfo->typelib->data[blob->offset];
>                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giconstantinfo.c:149:27: warning: cast from 'guchar _' (aka 'unsigned char *') to 'guint16 *' (aka 'unsigned short *') increases required alignment from 1 to 2 [-Wcast-align]
>               value->v_uint16 = *(guint16_)&rinfo->typelib->data[blob->offset];
>                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giconstantinfo.c:152:26: warning: cast from 'guchar _' (aka 'unsigned char *') to 'gint32 *' (aka 'int *') increases required alignment from 1 to 4 [-Wcast-align]
>               value->v_int32 = *(gint32_)&rinfo->typelib->data[blob->offset];
>                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giconstantinfo.c:155:27: warning: cast from 'guchar _' (aka 'unsigned char *') to 'guint32 *' (aka 'unsigned int *') increases required alignment from 1 to 4 [-Wcast-align]
>               value->v_uint32 = *(guint32_)&rinfo->typelib->data[blob->offset];
>                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 7 warnings generated.
>   CC       libgirepository_1_0_la-gienuminfo.lo
> girepository/gienuminfo.c:67:10: warning: cast from 'guchar _' (aka 'unsigned char *') to 'EnumBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (EnumBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gienuminfo.c:92:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'EnumBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (EnumBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gienuminfo.c:121:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)rinfo->typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gienuminfo.c:146:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'EnumBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (EnumBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gienuminfo.c:174:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)rinfo->typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gienuminfo.c:175:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'EnumBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (EnumBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gienuminfo.c:207:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'EnumBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (EnumBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gienuminfo.c:231:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ValueBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ValueBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 8 warnings generated.
>   CC       libgirepository_1_0_la-gifieldinfo.lo
> girepository/gifieldinfo.c:72:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'FieldBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (FieldBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gifieldinfo.c:103:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'FieldBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (FieldBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gifieldinfo.c:126:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'FieldBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (FieldBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gifieldinfo.c:144:20: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   Header *header = (Header *)rinfo->typelib->data;
>                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gifieldinfo.c:151:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'FieldBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (FieldBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 5 warnings generated.
>   CC       libgirepository_1_0_la-gifunctioninfo.lo
> girepository/gifunctioninfo.c:65:20: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   Header *header = (Header *)rinfo->typelib->data;
>                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gifunctioninfo.c:70:29: warning: cast from 'guchar *' (aka 'unsigned char *') to 'FunctionBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>       FunctionBlob *fblob = (FunctionBlob *)&rinfo->typelib->data[offset];
>                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gifunctioninfo.c:103:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'FunctionBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (FunctionBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gifunctioninfo.c:127:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'FunctionBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (FunctionBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gifunctioninfo.c:176:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'FunctionBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (FunctionBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gifunctioninfo.c:204:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'FunctionBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (FunctionBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 6 warnings generated.
>   CC       libgirepository_1_0_la-ginvoke.lo
>   CC       libgirepository_1_0_la-giinterfaceinfo.lo
> girepository/giinterfaceinfo.c:70:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'InterfaceBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (InterfaceBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:95:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'InterfaceBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (InterfaceBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:119:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'InterfaceBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (InterfaceBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:146:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)rinfo->typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:147:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'InterfaceBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (InterfaceBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:174:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'InterfaceBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (InterfaceBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:201:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)rinfo->typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:202:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'InterfaceBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (InterfaceBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:230:20: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   Header *header = (Header *)rinfo->typelib->data;
>                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:231:25: warning: cast from 'guchar *' (aka 'unsigned char *') to 'InterfaceBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   InterfaceBlob *blob = (InterfaceBlob *)&rinfo->typelib->data[rinfo->offset];
>                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:257:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'InterfaceBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (InterfaceBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:284:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)rinfo->typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:285:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'InterfaceBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (InterfaceBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:348:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'InterfaceBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (InterfaceBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:375:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)rinfo->typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:376:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'InterfaceBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (InterfaceBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:412:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)rinfo->typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:413:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'InterfaceBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (InterfaceBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:441:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'InterfaceBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (InterfaceBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:468:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)rinfo->typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:469:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'InterfaceBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (InterfaceBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giinterfaceinfo.c:501:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'InterfaceBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (InterfaceBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 22 warnings generated.
>   CC       libgirepository_1_0_la-giobjectinfo.lo
> girepository/giobjectinfo.c:66:20: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   Header *header = (Header *)rinfo->typelib->data;
>                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:67:22: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   ObjectBlob *blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:77:20: warning: cast from 'guchar *' (aka 'unsigned char *') to 'FieldBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>       field_blob = (FieldBlob *)&rinfo->typelib->data[offset];
>                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:104:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:131:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:154:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:176:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:199:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:221:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:246:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:269:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:316:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:342:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)rinfo->typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:343:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:369:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:396:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)rinfo->typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:397:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:431:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)rinfo->typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:432:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:514:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:541:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)rinfo->typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:542:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:603:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:630:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)rinfo->typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:631:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:671:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)rinfo->typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:672:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:759:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:786:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)rinfo->typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:787:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:819:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:882:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:930:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:979:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giobjectinfo.c:1028:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ObjectBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (ObjectBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 35 warnings generated.
>   CC       libgirepository_1_0_la-gipropertyinfo.lo
> girepository/gipropertyinfo.c:67:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'PropertyBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (PropertyBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gipropertyinfo.c:126:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'PropertyBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (PropertyBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 2 warnings generated.
>   CC       libgirepository_1_0_la-giregisteredtypeinfo.lo
> girepository/giregisteredtypeinfo.c:79:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'RegisteredTypeBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (RegisteredTypeBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/giregisteredtypeinfo.c:108:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'RegisteredTypeBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (RegisteredTypeBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 2 warnings generated.
>   CC       libgirepository_1_0_la-girepository.lo
> girepository/girepository.c:264:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~
> girepository/girepository.c:300:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header_)typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~
> girepository/girepository.c:398:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *)typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~
> girepository/girepository.c:600:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *) typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~
> girepository/girepository.c:695:19: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   n_interfaces = ((Header *)typelib->data)->n_local_entries;
>                   ^~~~~~~~~~~~~~~~~~~~~~~
> girepository/girepository.c:1023:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *) typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~
> girepository/girepository.c:1059:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *) typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~
> girepository/girepository.c:1096:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *) typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~
> girepository/girepository.c:1502:12: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   header = (Header *) typelib->data;
>            ^~~~~~~~~~~~~~~~~~~~~~~~
> 9 warnings generated.
>   CC       libgirepository_1_0_la-girffi.lo
>   CC       libgirepository_1_0_la-gisignalinfo.lo
> girepository/gisignalinfo.c:73:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SignalBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (SignalBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gisignalinfo.c:119:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SignalBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (SignalBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gisignalinfo.c:145:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SignalBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   blob = (SignalBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 3 warnings generated.
>   CC       libgirepository_1_0_la-gistructinfo.lo
> girepository/gistructinfo.c:64:22: warning: cast from 'guchar *' (aka 'unsigned char *') to 'StructBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   StructBlob *blob = (StructBlob *)&rinfo->typelib->data[rinfo->offset];
>                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gistructinfo.c:83:20: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   Header *header = (Header *)rinfo->typelib->data;
>                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gistructinfo.c:90:20: warning: cast from 'guchar *' (aka 'unsigned char *') to 'FieldBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>       field_blob = (FieldBlob *)&rinfo->typelib->data[offset];
>                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gistructinfo.c:134:22: warning: cast from 'guchar *' (aka 'unsigned char *') to 'StructBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   StructBlob *blob = (StructBlob *)&rinfo->typelib->data[rinfo->offset];
>                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gistructinfo.c:135:20: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   Header *header = (Header *)rinfo->typelib->data;
>                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gistructinfo.c:141:31: warning: cast from 'guchar *' (aka 'unsigned char *') to 'FieldBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>       FieldBlob *field_blob = (FieldBlob *)&rinfo->typelib->data[offset];
>                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gistructinfo.c:172:22: warning: cast from 'guchar *' (aka 'unsigned char *') to 'StructBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   StructBlob *blob = (StructBlob *)&rinfo->typelib->data[rinfo->offset];
>                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gistructinfo.c:192:22: warning: cast from 'guchar *' (aka 'unsigned char *') to 'StructBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   StructBlob *blob = (StructBlob *)&rinfo->typelib->data[rinfo->offset];
>                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gistructinfo.c:193:20: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   Header *header = (Header *)rinfo->typelib->data;
>                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gistructinfo.c:217:20: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   Header *header = (Header *)rinfo->typelib->data;
>                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gistructinfo.c:218:22: warning: cast from 'guchar *' (aka 'unsigned char *') to 'StructBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   StructBlob *blob = (StructBlob *)&rinfo->typelib->data[rinfo->offset];
>                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gistructinfo.c:238:22: warning: cast from 'guchar *' (aka 'unsigned char *') to 'StructBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   StructBlob *blob = (StructBlob *)&rinfo->typelib->data[rinfo->offset];
>                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gistructinfo.c:255:22: warning: cast from 'guchar *' (aka 'unsigned char *') to 'StructBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   StructBlob *blob = (StructBlob *)&rinfo->typelib->data[rinfo->offset];
>                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gistructinfo.c:272:22: warning: cast from 'guchar *' (aka 'unsigned char *') to 'StructBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   StructBlob *blob = (StructBlob *)&rinfo->typelib->data[rinfo->offset];
>                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gistructinfo.c:291:22: warning: cast from 'guchar *' (aka 'unsigned char *') to 'StructBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   StructBlob *blob = (StructBlob *)&rinfo->typelib->data[rinfo->offset];
>                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 15 warnings generated.
>   CC       libgirepository_1_0_la-gitypeinfo.lo
> girepository/gitypeinfo.c:72:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SimpleTypeBlob *' (aka 'union _SimpleTypeBlob *') increases required alignment from 1 to 4 [-Wcast-align]
>   type = (SimpleTypeBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypeinfo.c:78:34: warning: cast from 'guchar *' (aka 'unsigned char *') to 'InterfaceTypeBlob *' increases required alignment from 1 to 2 [-Wcast-align]
>       InterfaceTypeBlob *iface = (InterfaceTypeBlob *)&rinfo->typelib->data[rinfo->offset];
>                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypeinfo.c:102:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SimpleTypeBlob *' (aka 'union _SimpleTypeBlob *') increases required alignment from 1 to 4 [-Wcast-align]
>   type = (SimpleTypeBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypeinfo.c:110:34: warning: cast from 'guchar *' (aka 'unsigned char *') to 'InterfaceTypeBlob *' increases required alignment from 1 to 2 [-Wcast-align]
>       InterfaceTypeBlob *iface = (InterfaceTypeBlob *)&rinfo->typelib->data[rinfo->offset];
>                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypeinfo.c:135:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SimpleTypeBlob *' (aka 'union _SimpleTypeBlob *') increases required alignment from 1 to 4 [-Wcast-align]
>   type = (SimpleTypeBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypeinfo.c:139:30: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ParamTypeBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>       ParamTypeBlob *param = (ParamTypeBlob *)&rinfo->typelib->data[rinfo->offset];
>                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypeinfo.c:185:28: warning: cast from 'guchar *' (aka 'unsigned char *') to 'CommonBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>       CommonBlob *common = (CommonBlob *)&rinfo->typelib->data[rinfo->offset];
>                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypeinfo.c:202:30: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SimpleTypeBlob *' (aka 'union _SimpleTypeBlob *') increases required alignment from 1 to 4 [-Wcast-align]
>       SimpleTypeBlob *type = (SimpleTypeBlob *)&rinfo->typelib->data[rinfo->offset];
>                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypeinfo.c:205:37: warning: cast from 'guchar *' (aka 'unsigned char *') to 'InterfaceTypeBlob *' increases required alignment from 1 to 2 [-Wcast-align]
>           InterfaceTypeBlob *blob = (InterfaceTypeBlob *)&rinfo->typelib->data[rinfo->offset];
>                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypeinfo.c:233:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SimpleTypeBlob *' (aka 'union _SimpleTypeBlob *') increases required alignment from 1 to 4 [-Wcast-align]
>   type = (SimpleTypeBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypeinfo.c:237:29: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ArrayTypeBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>       ArrayTypeBlob *blob = (ArrayTypeBlob *)&rinfo->typelib->data[rinfo->offset];
>                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypeinfo.c:267:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SimpleTypeBlob *' (aka 'union _SimpleTypeBlob *') increases required alignment from 1 to 4 [-Wcast-align]
>   type = (SimpleTypeBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypeinfo.c:271:29: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ArrayTypeBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>       ArrayTypeBlob *blob = (ArrayTypeBlob *)&rinfo->typelib->data[rinfo->offset];
>                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypeinfo.c:301:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SimpleTypeBlob *' (aka 'union _SimpleTypeBlob *') increases required alignment from 1 to 4 [-Wcast-align]
>   type = (SimpleTypeBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypeinfo.c:305:29: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ArrayTypeBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>       ArrayTypeBlob *blob = (ArrayTypeBlob *)&rinfo->typelib->data[rinfo->offset];
>                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypeinfo.c:333:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'SimpleTypeBlob *' (aka 'union _SimpleTypeBlob *') increases required alignment from 1 to 4 [-Wcast-align]
>   type = (SimpleTypeBlob *)&rinfo->typelib->data[rinfo->offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypeinfo.c:337:29: warning: cast from 'guchar *' (aka 'unsigned char *') to 'ArrayTypeBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>       ArrayTypeBlob *blob = (ArrayTypeBlob *)&rinfo->typelib->data[rinfo->offset];
>                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 17 warnings generated.
>   CC       libgirepository_1_0_la-gitypelib.lo
> girepository/gitypelib.c:64:20: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   Header *header = (Header *)typelib->data;
>                    ^~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypelib.c:87:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'DirEntry *' increases required alignment from 1 to 4 [-Wcast-align]
>   return (DirEntry *)&typelib->data[offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypelib.c:104:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'CommonBlob *' increases required alignment from 1 to 4 [-Wcast-align]
>   return (CommonBlob *)&typelib->data[offset];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypelib.c:147:20: warning: cast from 'guchar *' (aka 'unsigned char *') to 'Header *' increases required alignment from 1 to 4 [-Wcast-align]
>   Header *header = (Header *)typelib->data;
>                    ^~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypelib.c:149:10: warning: cast from 'guchar *' (aka 'unsigned char *') to 'DirEntry *' increases required alignment from 1 to 4 [-Wcast-align]
>   return (DirEntry *)&typelib->data[header->directory + (index - 1) \* header->entry_blob_size];
>          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> girepository/gitypelib.c:156:20: wa
