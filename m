From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xapianBindings compilation error on master
Date: Sun, 13 Mar 2016 19:42:38 +0000
Message-ID: <13899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13899
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build . -A xapianBindings` fails with:

```
these derivations will be built:
  /nix/store/2igkwwn7p86h6izg972483mpdqi0hgdw-xapian-bindings-1.2.8.drv
building path(s) ‘/nix/store/4g4m6y5vnmi4smv8b3gqf3p3i4nrzs7b-xapian-bindings-1.2.8’
unpacking sources
unpacking source archive /nix/store/nylbli52yx7i880sr5g1m18190fjc1a6-xapian-bindings-1.2.8.tar.gz
source root is xapian-bindings-1.2.8
setting SOURCE_DATE_EPOCH to timestamp 1323841886 of file xapian-bindings-1.2.8/csharp/xapian_wrap.h
patching sources
configuring
fixing libtool script ./ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/4g4m6y5vnmi4smv8b3gqf3p3i4nrzs7b-xapian-bindings-1.2.8 --with-php --with-python --with-ruby 
checking for a BSD-compatible install... /nix/store/95wmyhk0y60r09b98l6v4vswv5m7xm4q-coreutils-8.25/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/95wmyhk0y60r09b98l6v4vswv5m7xm4q-coreutils-8.25/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking how to create a ustar tar archive... gnutar
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking how to print strings... printf
checking for style of include used by make... GNU
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking dependency style of gcc... none
checking for a sed that does not truncate output... /nix/store/wgy9kf7z23wd422nirlylq0whhy49ipw-gnused-4.2.2/bin/sed
checking for grep that handles long lines and -e... /nix/store/y50jbamh4iw1nhgyi3xdxg14fd8hslpg-gnugrep-2.22/bin/grep
checking for egrep... /nix/store/y50jbamh4iw1nhgyi3xdxg14fd8hslpg-gnugrep-2.22/bin/grep -E
checking for fgrep... /nix/store/y50jbamh4iw1nhgyi3xdxg14fd8hslpg-gnugrep-2.22/bin/grep -F
checking for ld used by gcc... /nix/store/dxk25sxgxb9sxb9sdwmxy6rdrd86hp94-gcc-wrapper-4.9.3/bin/ld
checking if the linker (/nix/store/dxk25sxgxb9sxb9sdwmxy6rdrd86hp94-gcc-wrapper-4.9.3/bin/ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... /nix/store/6iqy0d7919hvn4ii0jbm2fgky3dqy914-binutils-2.23.1/bin/nm -B
checking the name lister (/nix/store/6iqy0d7919hvn4ii0jbm2fgky3dqy914-binutils-2.23.1/bin/nm -B) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking whether the shell understands some XSI constructs... yes
checking whether the shell understands "+="... yes
checking how to convert x86_64-unknown-linux-gnu file names to x86_64-unknown-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-unknown-linux-gnu file names to toolchain format... func_convert_file_noop
checking for /nix/store/dxk25sxgxb9sxb9sdwmxy6rdrd86hp94-gcc-wrapper-4.9.3/bin/ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for ar... ar
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse /nix/store/6iqy0d7919hvn4ii0jbm2fgky3dqy914-binutils-2.23.1/bin/nm -B output from gcc object... ok
checking for sysroot... no
./configure: line 6449: /usr/bin/file: No such file or directory
checking for mt... no
checking if : is a manifest tool... no
checking how to run the C preprocessor... gcc -E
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
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... yes
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (/nix/store/dxk25sxgxb9sxb9sdwmxy6rdrd86hp94-gcc-wrapper-4.9.3/bin/ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking whether we are using the GNU C++ compiler... yes
checking whether g++ accepts -g... yes
checking dependency style of g++... none
checking how to run the C++ preprocessor... g++ -E
checking for ld used by g++... /nix/store/dxk25sxgxb9sxb9sdwmxy6rdrd86hp94-gcc-wrapper-4.9.3/bin/ld
checking if the linker (/nix/store/dxk25sxgxb9sxb9sdwmxy6rdrd86hp94-gcc-wrapper-4.9.3/bin/ld) is GNU ld... yes
checking whether the g++ linker (/nix/store/dxk25sxgxb9sxb9sdwmxy6rdrd86hp94-gcc-wrapper-4.9.3/bin/ld) supports shared libraries... yes
checking for g++ option to produce PIC... -fPIC -DPIC
checking if g++ PIC flag -fPIC -DPIC works... yes
checking if g++ static flag -static works... yes
checking if g++ supports -c -o file.o... yes
checking if g++ supports -c -o file.o... (cached) yes
checking whether the g++ linker (/nix/store/dxk25sxgxb9sxb9sdwmxy6rdrd86hp94-gcc-wrapper-4.9.3/bin/ld) supports shared libraries... yes
checking dynamic linker characteristics... (cached) GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking for xapian-config... /nix/store/bqlk1jg5l30s8x3ykfg2qhrrifadc92b-xapian-1.2.21/bin/xapian-config
checking /nix/store/bqlk1jg5l30s8x3ykfg2qhrrifadc92b-xapian-1.2.21/bin/xapian-config works... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking for python... /nix/store/awbf3jh262m1k16hxgbgngdmxv66gd79-python-2.7.11/bin/python
checking /nix/store/awbf3jh262m1k16hxgbgngdmxv66gd79-python-2.7.11/bin/python version... 2.7
checking for /nix/store/awbf3jh262m1k16hxgbgngdmxv66gd79-python-2.7.11/include/python2.7/Python.h... yes
checking for directory to install python bindings in... /nix/store/4g4m6y5vnmi4smv8b3gqf3p3i4nrzs7b-xapian-bindings-1.2.8/lib/python2.7/site-packages
checking for python libraries to link against... 
checking for python module extension... .so
checking for php-config... /nix/store/y2fsagrqh2pv77mqhwgdzk8bisda6q5c-php-5.6.18/bin/php-config
checking /nix/store/y2fsagrqh2pv77mqhwgdzk8bisda6q5c-php-5.6.18/bin/php-config version... 5.6.18
checking for PHP extension directory... /nix/store/4g4m6y5vnmi4smv8b3gqf3p3i4nrzs7b-xapian-bindings-1.2.8/lib/php
checking for zend.h... no
configure: error: '/nix/store/y2fsagrqh2pv77mqhwgdzk8bisda6q5c-php-5.6.18/bin/php-config --includes' reports '-I/nix/store/y2fsagrqh2pv77mqhwgdzk8bisda6q5c-php-5.6.18/include/php -I/nix/store/y2fsagrqh2pv77mqhwgdzk8bisda6q5c-php-5.6.18/include/php/main -I/nix/store/y2fsagrqh2pv77mqhwgdzk8bisda6q5c-php-5.6.18/include/php/TSRM -I/nix/store/y2fsagrqh2pv77mqhwgdzk8bisda6q5c-php-5.6.18/include/php/Zend -I/nix/store/y2fsagrqh2pv77mqhwgdzk8bisda6q5c-php-5.6.18/include/php/ext -I/nix/store/y2fsagrqh2pv77mqhwgdzk8bisda6q5c-php-5.6.18/include/php/ext/date/lib' but zend.h can't be included from there
builder for ‘/nix/store/2igkwwn7p86h6izg972483mpdqi0hgdw-xapian-bindings-1.2.8.drv’ failed with exit code 1
error: build of ‘/nix/store/2igkwwn7p86h6izg972483mpdqi0hgdw-xapian-bindings-1.2.8.drv’ failed
```

/cc @chaoflow

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13899
