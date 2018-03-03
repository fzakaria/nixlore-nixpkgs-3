From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcdio-0.82 not building
Date: Sat, 03 Mar 2018 22:15:52 +0000
Message-ID: <36267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36267
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Relevant-looking bit of stderr:
```
Making all in cdio++
make[3]: Entering directory '/tmp/nix-build-libcdio-0.82.drv-0/libcdio-0.82/lib/cdio++'
/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash ../../libtool --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I../.. -I../../include/ -I../../include    -g -O2 -c -o iso9660.lo iso9660.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I../.. -I../../include/ -I../../include -g -O2 -c iso9660.cpp  -fPIC -DPIC -o .libs/iso9660.o
In file included from ../../include/cdio++/iso9660.hpp:29:0,
                 from iso9660.cpp:24:
../../include/cdio/iso9660.h:277:45: error: flexible array member 'iso9660_dir_s::filename' not at end of 'struct iso9660_pvd_s'
   char             filename[EMPTY_ARRAY_SIZE];
                                             ^
../../include/cdio/iso9660.h:310:20: note: next member 'char iso9660_pvd_s::root_directory_filename' declared here
   char             root_directory_filename;      /**< Is '\\0' or root
                    ^~~~~~~~~~~~~~~~~~~~~~~
../../include/cdio/iso9660.h:283:8: note: in the definition of 'struct iso9660_pvd_s'
 struct iso9660_pvd_s {
        ^~~~~~~~~~~~~
../../include/cdio/iso9660.h:277:45: error: flexible array member 'iso9660_dir_s::filename' not at end of 'struct iso9660_svd_s'
   char             filename[EMPTY_ARRAY_SIZE];
                                             ^
../../include/cdio/iso9660.h:424:20: note: next member 'char iso9660_svd_s::root_directory_filename' declared here
   char             root_directory_filename;      /**< Is '\\0' or root
                    ^~~~~~~~~~~~~~~~~~~~~~~
../../include/cdio/iso9660.h:392:8: note: in the definition of 'struct iso9660_svd_s'
 struct iso9660_svd_s {
        ^~~~~~~~~~~~~
../../include/cdio/iso9660.h:277:45: error: flexible array member 'iso9660_dir_s::filename' not at end of 'class ISO9660::PVD'
   char             filename[EMPTY_ARRAY_SIZE];
                                             ^
../../include/cdio/iso9660.h:310:20: note: next member 'char iso9660_pvd_s::root_directory_filename' declared here
   char             root_directory_filename;      /**< Is '\\0' or root
                    ^~~~~~~~~~~~~~~~~~~~~~~
In file included from iso9660.cpp:24:0:
../../include/cdio++/iso9660.hpp:43:9: note: in the definition of 'class ISO9660::PVD'
   class PVD  // Primary Volume ID
         ^~~
make[3]: *** [Makefile:407: iso9660.lo] Error 1
make[3]: Leaving directory '/tmp/nix-build-libcdio-0.82.drv-0/libcdio-0.82/lib/cdio++'
make[2]: *** [Makefile:296: all-recursive] Error 1
make[2]: Leaving directory '/tmp/nix-build-libcdio-0.82.drv-0/libcdio-0.82/lib'
make[1]: *** [Makefile:427: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-libcdio-0.82.drv-0/libcdio-0.82'
make: *** [Makefile:322: all] Error 2
builder for ‘/nix/store/8jh3yvc2g7y706ggrg0b4r9m6ci4acdf-libcdio-0.82.drv’ failed with exit code 2
error: build of ‘/nix/store/8jh3yvc2g7y706ggrg0b4r9m6ci4acdf-libcdio-0.82.drv’ failed
```
### Steps to reproduce
```
cd nixpkgs
nix-bulid . -A libcdio082
```
This version is required by, amongst other things, cmus and abcde.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 18.03.git.e860b65 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `""`
 - nixpkgs: `/home/james/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36267
