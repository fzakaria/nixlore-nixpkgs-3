From: "logarytm" <logarytm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php56Packages.memcached fails to build on 16.09 (missing -lz)
Date: Tue, 14 Feb 2017 13:22:28 +0000
Message-ID: <22790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22790
X-GitHub-Login: logarytm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`php56Packages.memcached` fails to compile on 16.09 due to missing `-lz`. Attaching log from `nixos-rebuild switch`.

```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/y1vfnn0ay9p8586ywr01qx3awryqfk2p-php-memcached-2.2.0.drv
  /nix/store/szfs70763mil5mnvmsqw1jqzk81cjayk-system-path.drv
  /nix/store/1gx2pfy9dwnk1z5bczgah86rm31yjxla-unit-polkit.service.drv
  /nix/store/jpafvvyq2ghyzdwc9blkg03n0z2xzwjv-dbus-conf.drv
  /nix/store/cr1yv9253nk1mhnpmfhijpwlbraz125j-unit-dbus.service.drv
  /nix/store/aigpwirg66qmibrga4fq8qm8ly50xx7g-system-units.drv
  /nix/store/sypnhf357vp80c6z3j0gmly8znyciipp-unit-dbus.service.drv
  /nix/store/vskf04q48nprcxd2kcz5fmcgwy0mpsp5-user-units.drv
  /nix/store/dhm4klbakd4xlxhw1603f6h70n3v4bpc-etc.drv
  /nix/store/v1z9vspm3zl1n5jwb37h1jznihda8zfj-nixos-system-nixos-16.09.1650.d2cd8a0.drv
building path(s) ‘/nix/store/bx33j64mvbrchxficikxhngkphq1sgf4-php-memcached-2.2.0’
unpacking sources
unpacking source archive /nix/store/abjavrvhv6v8jz3233njriy7zn19bg1p-memcached-2.2.0.tgz
source root is memcached-2.2.0
setting SOURCE_DATE_EPOCH to timestamp 1396347819 of file memcached-2.2.0/tests/version.phpt
patching sources
autoreconfPhase
Configuring for:
PHP Api Version:         20131106
Zend Module Api No:      20131226
Zend Extension Api No:   220131226
configuring
fixing libtool script ./ltmain.sh
configure flags: --disable-static --prefix=/nix/store/bx33j64mvbrchxficikxhngkphq1sgf4-php-memcached-2.2.0 --with-zlib-dir=/nix/store/swnkvrdq6ff55kvm2bxci13kfvh8pdd5-zlib-1.2.8-dev --with-libmemcached-dir=/nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18 
checking for grep that handles long lines and -e... /nix/store/slrbnmc69dly2gf4by296n32ypsccr0f-gnugrep-2.25/bin/grep
checking for egrep... /nix/store/slrbnmc69dly2gf4by296n32ypsccr0f-gnugrep-2.25/bin/grep -E
checking for a sed that does not truncate output... /nix/store/c6pcdai9nwd2zmcnbz96j239mgs61qxj-gnused-4.2.2/bin/sed
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking how to run the C preprocessor... gcc -E
checking for icc... no
checking for suncc... no
checking whether gcc and cc understand -c and -o together... yes
checking for system library directory... lib
checking if compiler supports -R... no
checking if compiler supports -Wl,-rpath,... yes
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking target system type... x86_64-unknown-linux-gnu
checking for PHP prefix... /nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30
checking for PHP includes... -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/main -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/TSRM -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/Zend -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext/date/lib
checking for PHP extension directory... $(out)/lib/php/extensions
checking for PHP installed headers prefix... /nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php
checking if debug is enabled... no
checking if zts is enabled... no
checking for re2c... no
configure: WARNING: You will need re2c 0.13.4 or later if you want to regenerate PHP parsers.
checking for gawk... gawk
checking whether to enable memcached support... yes, shared
checking for libmemcached... yes, shared
checking whether to enable memcached session handler support... yes
checking whether to enable memcached igbinary serializer support... no
checking whether to enable memcached json serializer support... no
checking whether to enable memcached msgpack serializer support... no
checking whether to enable memcached sasl support... yes
checking whether to enable memcached protocol support... no
checking for ZLIB... yes, shared
checking for pkg-config... /nix/store/y419xb805psvlia6rl2jjrxmfsin5v63-pkg-config-0.29/bin/pkg-config
checking for zlib location... /nix/store/swnkvrdq6ff55kvm2bxci13kfvh8pdd5-zlib-1.2.8-dev
checking for session includes... /nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php
checking for memcached session support... enabled
checking for memcached igbinary support... disabled
checking for memcached msgpack support... disabled
checking for libmemcached location... found version 1.0.18, under /nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18
checking whether to enable sasl support... yes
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
checking sasl/sasl.h usability... yes
checking sasl/sasl.h presence... yes
checking for sasl/sasl.h... yes
checking whether libmemcached supports sasl... yes
checking for sasl_client_init in -lsasl2... yes
checking for memcached protocol support... disabled
checking for ld used by gcc... /nix/store/mwncq6kfcl4iyxr74lihr39fdrghp40q-gcc-wrapper-5.4.0/bin/ld
checking if the linker (/nix/store/mwncq6kfcl4iyxr74lihr39fdrghp40q-gcc-wrapper-5.4.0/bin/ld) is GNU ld... yes
checking for /nix/store/mwncq6kfcl4iyxr74lihr39fdrghp40q-gcc-wrapper-5.4.0/bin/ld option to reload object files... -r
checking for BSD-compatible nm... /nix/store/2mvblw8kq86ncaidjrp3x4rssy1lhlhi-binutils-2.27/bin/nm -B
checking whether ln -s works... yes
checking how to recognize dependent libraries... pass_all
./configure: line 6559: /usr/bin/file: No such file or directory
checking dlfcn.h usability... yes
checking dlfcn.h presence... yes
checking for dlfcn.h... yes
checking the maximum length of command line arguments... 1572864
checking command to parse /nix/store/2mvblw8kq86ncaidjrp3x4rssy1lhlhi-binutils-2.27/bin/nm -B output from gcc object... ok
checking for objdir... .libs
checking for ar... ar
checking for ranlib... ranlib
checking for strip... strip
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC
checking if gcc PIC flag -fPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking whether the gcc linker (/nix/store/mwncq6kfcl4iyxr74lihr39fdrghp40q-gcc-wrapper-5.4.0/bin/ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no

creating libtool
appending configuration tag "CXX" to libtool
checking whether the g++ linker (/nix/store/mwncq6kfcl4iyxr74lihr39fdrghp40q-gcc-wrapper-5.4.0/bin/ld) supports shared libraries... yes
checking for g++ option to produce PIC... 
checking if g++ static flag  works... yes
checking if g++ supports -c -o file.o... yes
checking whether the g++ linker (/nix/store/mwncq6kfcl4iyxr74lihr39fdrghp40q-gcc-wrapper-5.4.0/bin/ld) supports shared libraries... yes
checking dynamic linker characteristics... GNU/Linux ld.so
(cached) (cached) checking how to hardcode library paths into programs... unsupported
configure: creating ./config.status
config.status: creating config.h
building
make flags: SHELL=/nix/store/gabjbkwga2dhhp2wzyaxl83r8hjjfc37-bash-4.3-p48/bin/bash EXTENSION_DIR=$(out)/lib/php/extensions   
/nix/store/gabjbkwga2dhhp2wzyaxl83r8hjjfc37-bash-4.3-p48/bin/bash /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/libtool --mode=compile gcc -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php    -I. -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -DPHP_ATOM_INC -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/include -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/main -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/main -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/TSRM -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/Zend -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext/date/lib -I/nix/store/swnkvrdq6ff55kvm2bxci13kfvh8pdd5-zlib-1.2.8-dev/include -I/nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/include  -DHAVE_CONFIG_H  -g -O2   -c /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/php_memcached.c -o php_memcached.lo 
mkdir .libs
 gcc -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php -I. -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -DPHP_ATOM_INC -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/include -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/main -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/main -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/TSRM -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/Zend -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext/date/lib -I/nix/store/swnkvrdq6ff55kvm2bxci13kfvh8pdd5-zlib-1.2.8-dev/include -I/nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/include -DHAVE_CONFIG_H -g -O2 -c /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/php_memcached.c  -fPIC -DPIC -o .libs/php_memcached.o
/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/php_memcached.c: In function 'zim_Memcached_fetch':
/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/php_memcached.c:1067:55: warning: passing argument 4 of 'add_assoc_stringl_ex' discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
  add_assoc_stringl_ex(return_value, ZEND_STRS("key"), res_key, res_key_len, 1);
                                                       ^
In file included from /nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/main/php.h:39:0,
                 from /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/php_memcached.h:22,
                 from /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/php_memcached.c:25:
/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/Zend/zend_API.h:386:14: note: expected 'char *' but argument is of type 'const char *'
 ZEND_API int add_assoc_stringl_ex(zval *arg, const char *key, uint key_len, char *str, uint length, int duplicate);
              ^
/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/php_memcached.c: In function 'zim_Memcached_fetchAll':
/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/php_memcached.c:1126:49: warning: passing argument 4 of 'add_assoc_stringl_ex' discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
   add_assoc_stringl_ex(entry, ZEND_STRS("key"), res_key, res_key_len, 1);
                                                 ^
In file included from /nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/main/php.h:39:0,
                 from /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/php_memcached.h:22,
                 from /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/php_memcached.c:25:
/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/Zend/zend_API.h:386:14: note: expected 'char *' but argument is of type 'const char *'
 ZEND_API int add_assoc_stringl_ex(zval *arg, const char *key, uint key_len, char *str, uint length, int duplicate);
              ^
/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/php_memcached.c: In function 'php_memc_do_result_callback':
/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/php_memcached.c:3675:51: warning: passing argument 4 of 'add_assoc_stringl_ex' discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
  add_assoc_stringl_ex(z_result, ZEND_STRS("key"), res_key, res_key_len, 1);
                                                   ^
In file included from /nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/main/php.h:39:0,
                 from /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/php_memcached.h:22,
                 from /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/php_memcached.c:25:
/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/Zend/zend_API.h:386:14: note: expected 'char *' but argument is of type 'const char *'
 ZEND_API int add_assoc_stringl_ex(zval *arg, const char *key, uint key_len, char *str, uint length, int duplicate);
              ^
/nix/store/gabjbkwga2dhhp2wzyaxl83r8hjjfc37-bash-4.3-p48/bin/bash /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/libtool --mode=compile gcc -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php    -I. -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -DPHP_ATOM_INC -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/include -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/main -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/main -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/TSRM -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/Zend -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext/date/lib -I/nix/store/swnkvrdq6ff55kvm2bxci13kfvh8pdd5-zlib-1.2.8-dev/include -I/nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/include  -DHAVE_CONFIG_H  -g -O2   -c /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/php_libmemcached_compat.c -o php_libmemcached_compat.lo 
 gcc -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php -I. -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -DPHP_ATOM_INC -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/include -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/main -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/main -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/TSRM -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/Zend -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext/date/lib -I/nix/store/swnkvrdq6ff55kvm2bxci13kfvh8pdd5-zlib-1.2.8-dev/include -I/nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/include -DHAVE_CONFIG_H -g -O2 -c /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/php_libmemcached_compat.c  -fPIC -DPIC -o .libs/php_libmemcached_compat.o
/nix/store/gabjbkwga2dhhp2wzyaxl83r8hjjfc37-bash-4.3-p48/bin/bash /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/libtool --mode=compile gcc -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php    -I. -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -DPHP_ATOM_INC -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/include -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/main -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/main -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/TSRM -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/Zend -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext/date/lib -I/nix/store/swnkvrdq6ff55kvm2bxci13kfvh8pdd5-zlib-1.2.8-dev/include -I/nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/include  -DHAVE_CONFIG_H  -g -O2   -c /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/fastlz/fastlz.c -o fastlz/fastlz.lo 
mkdir fastlz/.libs
 gcc -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php -I. -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -DPHP_ATOM_INC -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/include -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/main -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/main -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/TSRM -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/Zend -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext/date/lib -I/nix/store/swnkvrdq6ff55kvm2bxci13kfvh8pdd5-zlib-1.2.8-dev/include -I/nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/include -DHAVE_CONFIG_H -g -O2 -c /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/fastlz/fastlz.c  -fPIC -DPIC -o fastlz/.libs/fastlz.o
/nix/store/gabjbkwga2dhhp2wzyaxl83r8hjjfc37-bash-4.3-p48/bin/bash /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/libtool --mode=compile gcc -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php    -I. -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -DPHP_ATOM_INC -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/include -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/main -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/main -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/TSRM -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/Zend -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext/date/lib -I/nix/store/swnkvrdq6ff55kvm2bxci13kfvh8pdd5-zlib-1.2.8-dev/include -I/nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/include  -DHAVE_CONFIG_H  -g -O2   -c /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/g_fmt.c -o g_fmt.lo 
 gcc -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php -I. -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -DPHP_ATOM_INC -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/include -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/main -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/main -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/TSRM -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/Zend -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext/date/lib -I/nix/store/swnkvrdq6ff55kvm2bxci13kfvh8pdd5-zlib-1.2.8-dev/include -I/nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/include -DHAVE_CONFIG_H -g -O2 -c /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/g_fmt.c  -fPIC -DPIC -o .libs/g_fmt.o
/nix/store/gabjbkwga2dhhp2wzyaxl83r8hjjfc37-bash-4.3-p48/bin/bash /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/libtool --mode=compile gcc -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php    -I. -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -DPHP_ATOM_INC -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/include -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/main -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/main -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/TSRM -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/Zend -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext/date/lib -I/nix/store/swnkvrdq6ff55kvm2bxci13kfvh8pdd5-zlib-1.2.8-dev/include -I/nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/include  -DHAVE_CONFIG_H  -g -O2   -c /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/php_memcached_session.c -o php_memcached_session.lo 
 gcc -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php -I. -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -DPHP_ATOM_INC -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/include -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/main -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/main -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/TSRM -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/Zend -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext/date/lib -I/nix/store/swnkvrdq6ff55kvm2bxci13kfvh8pdd5-zlib-1.2.8-dev/include -I/nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/include -DHAVE_CONFIG_H -g -O2 -c /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/php_memcached_session.c  -fPIC -DPIC -o .libs/php_memcached_session.o
/nix/store/gabjbkwga2dhhp2wzyaxl83r8hjjfc37-bash-4.3-p48/bin/bash /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/libtool --mode=link gcc -DPHP_ATOM_INC -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/include -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/main -I/tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0 -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/main -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/TSRM -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/Zend -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext -I/nix/store/w6k7hxfpvy2qw9dxv3x2akirfw4rb6ic-php-5.6.30/include/php/ext/date/lib -I/nix/store/swnkvrdq6ff55kvm2bxci13kfvh8pdd5-zlib-1.2.8-dev/include -I/nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/include  -DHAVE_CONFIG_H  -g -O2   -o memcached.la -export-dynamic -avoid-version -prefer-pic -module -rpath /tmp/nix-build-php-memcached-2.2.0.drv-0/memcached-2.2.0/modules  php_memcached.lo php_libmemcached_compat.lo fastlz/fastlz.lo g_fmt.lo php_memcached_session.lo -Wl,-rpath,/nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/lib -L/nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/lib -Wl,-rpath,/nix/store/swnkvrdq6ff55kvm2bxci13kfvh8pdd5-zlib-1.2.8-dev/lib -L/nix/store/swnkvrdq6ff55kvm2bxci13kfvh8pdd5-zlib-1.2.8-dev/lib -lz -lmemcached -lmemcachedutil -lsasl2
gcc -shared  .libs/php_memcached.o .libs/php_libmemcached_compat.o fastlz/.libs/fastlz.o .libs/g_fmt.o .libs/php_memcached_session.o  -Wl,--rpath -Wl,/nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/lib -Wl,--rpath -Wl,/nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/lib -L/nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/lib -L/nix/store/swnkvrdq6ff55kvm2bxci13kfvh8pdd5-zlib-1.2.8-dev/lib -lz /nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/lib/libmemcached.so -L/nix/store/l4xn3df4ic4rd3j0cf3300bb4bf0q83l-cyrus-sasl-2.1.26/lib -L/nix/store/rxahqlnfsl01gzx4k3b67l78hi4n6wdi-openssl-1.0.2k/lib -L/nix/store/gs36amglhgii6i9nb7wrlps2lnvcq4f6-gcc-5.4.0-lib/lib/../lib64 /nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/lib/libmemcachedutil.so -lsasl2  -Wl,-rpath -Wl,/nix/store/6mhszaw79h5fhfqcz2dq1brnjcn5ry69-libmemcached-1.0.18/lib -Wl,-rpath -Wl,/nix/store/swnkvrdq6ff55kvm2bxci13kfvh8pdd5-zlib-1.2.8-dev/lib -Wl,-soname -Wl,memcached.so -o .libs/memcached.so
/nix/store/2mvblw8kq86ncaidjrp3x4rssy1lhlhi-binutils-2.27/bin/ld: cannot find -lz
collect2: error: ld returned 1 exit status
make: *** [Makefile:194: memcached.la] Error 1
builder for ‘/nix/store/y1vfnn0ay9p8586ywr01qx3awryqfk2p-php-memcached-2.2.0.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/szfs70763mil5mnvmsqw1jqzk81cjayk-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/v1z9vspm3zl1n5jwb37h1jznihda8zfj-nixos-system-nixos-16.09.1650.d2cd8a0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/v1z9vspm3zl1n5jwb37h1jznihda8zfj-nixos-system-nixos-16.09.1650.d2cd8a0.drv’ failed
```

### Steps to reproduce

```nix
{
  environment.systemPackages = with pkgs; [
    php56
    php56Packages.memcached
  ];
}
```

## Technical details

* System: `16.09.1650.d2cd8a0 (Flounder)`
* Nix version: `nix-env (Nix) 1.11.6`
* Nixpkgs version: `16.09.1650.d2cd8a0`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22790
