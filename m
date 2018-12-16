From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libosmium: 2.14.2 -> 2.15.0
Date: Sun, 16 Dec 2018 00:23:37 +0000
Message-ID: <52237.c447607968@nixpkgs.nixlore.dev>
In-Reply-To: <52237@nixpkgs.nixlore.dev>
References: <52237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52237#issuecomment-447607968
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @das-g for testing.

`libosmium` is a header-only library, so it has no executable binaries to test.

Therefore, I tried to build osmium-tool 1.9.1 with it:
```bash
nix-build -A osmium-tool https://github.com/r-ryantm/nixpkgs/archive/2bae825da1fa56d2361785132eaf1d8632e915dd.tar.gz
```
This failed with
```
[  2%] Building CXX object src/CMakeFiles/osmium.dir/commands.cpp.o
In file included from /build/source/src/export/ruleset.hpp:4:0,
                 from /build/source/src/command_export.hpp:28,
                 from /build/source/src/commands.cpp:11:
/build/source/src/export/../util.hpp:37:11: error: using typedef-name 'using TagsFilter = class osmium::TagsFilterBase<bool>' after 'class'
     class TagsFilter;
           ^~~~~~~~~~
In file included from /build/source/src/export/options.hpp:26:0,
                 from /build/source/src/command_export.hpp:27,
                 from /build/source/src/commands.cpp:11:
/nix/store/z9bypxyfw8hcj9z1yhr1sh2j8qdwfnwg-libosmium-2.15.0/include/osmium/tags/tags_filter.hpp:157:44: note: 'using TagsFilter = class osmium::TagsFilterBase<bool>' has a previous declaration here
     using TagsFilter = TagsFilterBase<bool>;
                                            ^
make[2]: *** [src/CMakeFiles/osmium.dir/build.make:76: src/CMakeFiles/osmium.dir/commands.cpp.o] Error 1
```
full log
```
these derivations will be built:
  /nix/store/grd76bzy44m2pjklqa5z78ms1q4h1bpj-osmium-tool-1.9.1.drv
these paths will be fetched (0.27 MiB download, 1.95 MiB unpacked):
  /nix/store/v0lrmg139dmvr8qvrhcd47649j79nbps-source
copying path '/nix/store/v0lrmg139dmvr8qvrhcd47649j79nbps-source' from 'https://cache.nixos.org'...
building '/nix/store/grd76bzy44m2pjklqa5z78ms1q4h1bpj-osmium-tool-1.9.1.drv'...
unpacking sources
unpacking source archive /nix/store/v0lrmg139dmvr8qvrhcd47649j79nbps-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/aiphkmy2h847icrv9ywsa9i07qh6s9d6-osmium-tool-1.9.1/include -DCMAKE_INSTALL_LIBDIR=/nix/store/aiphkmy2h847icrv9ywsa9i07qh6s9d6-osmium-tool-1.9.1/lib -DCMAKE_INSTALL_NAME_DIR=/nix/store/aiphkmy2h847icrv9ywsa9i07qh6s9d6-osmium-tool-1.9.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_DEPLOYMENT_TARGET= -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/8rnh2n15w4wlz14wlg41b7mh8xjwjmsm-binutils-2.30/bin/strip -DCMAKE_RANLIB=/nix/store/8rnh2n15w4wlz14wlg41b7mh8xjwjmsm-binutils-2.30/bin/ranlib -DCMAKE_AR=/nix/store/8rnh2n15w4wlz14wlg41b7mh8xjwjmsm-binutils-2.30/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/aiphkmy2h847icrv9ywsa9i07qh6s9d6-osmium-tool-1.9.1
-- The C compiler identification is GNU 7.3.0
-- The CXX compiler identification is GNU 7.3.0
-- Check for working C compiler: /nix/store/x4hsbgl6bgr3wnxiipkag1sysrp7p80j-gcc-wrapper-7.3.0/bin/gcc
-- Check for working C compiler: /nix/store/x4hsbgl6bgr3wnxiipkag1sysrp7p80j-gcc-wrapper-7.3.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/x4hsbgl6bgr3wnxiipkag1sysrp7p80j-gcc-wrapper-7.3.0/bin/g++
-- Check for working CXX compiler: /nix/store/x4hsbgl6bgr3wnxiipkag1sysrp7p80j-gcc-wrapper-7.3.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Boost version: 1.67.0
-- Found the following Boost libraries:
--   program_options
-- Found ZLIB: /nix/store/ma27f3n6h01ppxbl6h1igdywhvy4cmr1-zlib-1.2.11/lib/libz.so (found version "1.2.11")
-- Looking for pthread.h
-- Looking for pthread.h - found
-- Looking for pthread_create
-- Looking for pthread_create - not found
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Found Threads: TRUE
-- Found Protozero: /nix/store/n11d3n69bpsw7za0gxwp8v0jp78aa26l-protozero-1.6.4/include (found suitable version "1.6.4", minimum required is "1.6.3")
-- Found EXPAT: /nix/store/rwafbrav49whqp3111lyg108ais3hsah-expat-2.2.6/lib/libexpat.so (found version "2.2.6")
-- Found BZip2: /nix/store/hadrbsgaycw017w0glx0679cx6g5y3q8-bzip2-1.0.6.0.1/lib/libbz2.so (found version "1.0.6")
-- Looking for BZ2_bzCompressInit
-- Looking for BZ2_bzCompressInit - found
-- Found Osmium: /nix/store/z9bypxyfw8hcj9z1yhr1sh2j8qdwfnwg-libosmium-2.15.0/include (found suitable version "2.15.0", minimum required is "2.14.2")
-- Looking for cppcheck
-- Looking for cppcheck - not found
--   Build target 'cppcheck' will not be available
-- Looking for iwyu_tool.py - not found
--   Make target 'iwyu' will not be available
-- Use C++ version: c++11
-- Build Type: Release
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- Looking for pandoc
-- Looking for pandoc - not found
--   Manual pages will not be built
-- Adding tests in add-locations-to-ways
-- Adding tests in apply-changes
-- Adding tests in cat
-- Adding tests in changeset-filter
-- Adding tests in check-refs
-- Adding tests in derive-changes
-- Adding tests in diff
-- Adding tests in export
-- Adding tests in extract
-- Adding tests in fileinfo
-- Adding tests in getid
-- Adding tests in getparents
-- Adding tests in merge
-- Adding tests in merge-changes
-- Adding tests in renumber
-- No tests for show command found
-- Adding tests in sort
-- Adding tests in tags-filter
-- Adding tests in time-filter
-- Adding tests in formats
-- Adding tests in help
-- Adding tests in misc
-- Looking for clang-tidy
-- Looking for clang-tidy - not found
--   Build target 'clang-tidy' will not be available.
-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_LIBDIR


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
building
build flags: -j1 -l1 SHELL=/nix/store/6abyjgibafsbhlc7v7lab50mb3dj81jg-bash-4.4-p23/bin/bash
Scanning dependencies of target osmium
[  1%] Building CXX object src/CMakeFiles/osmium.dir/main.cpp.o
[  2%] Building CXX object src/CMakeFiles/osmium.dir/commands.cpp.o
In file included from /build/source/src/export/ruleset.hpp:4:0,
                 from /build/source/src/command_export.hpp:28,
                 from /build/source/src/commands.cpp:11:
/build/source/src/export/../util.hpp:37:11: error: using typedef-name 'using TagsFilter = class osmium::TagsFilterBase<bool>' after 'class'
     class TagsFilter;
           ^~~~~~~~~~
In file included from /build/source/src/export/options.hpp:26:0,
                 from /build/source/src/command_export.hpp:27,
                 from /build/source/src/commands.cpp:11:
/nix/store/z9bypxyfw8hcj9z1yhr1sh2j8qdwfnwg-libosmium-2.15.0/include/osmium/tags/tags_filter.hpp:157:44: note: 'using TagsFilter = class osmium::TagsFilterBase<bool>' has a previous declaration here
     using TagsFilter = TagsFilterBase<bool>;
                                            ^
make[2]: *** [src/CMakeFiles/osmium.dir/build.make:76: src/CMakeFiles/osmium.dir/commands.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:109: src/CMakeFiles/osmium.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/grd76bzy44m2pjklqa5z78ms1q4h1bpj-osmium-tool-1.9.1.drv' failed with exit code 2
error: build of '/nix/store/grd76bzy44m2pjklqa5z78ms1q4h1bpj-osmium-tool-1.9.1.drv' failed

```
I'm not sure whether the culprit is osmium-tool 1.9.1 or libosmium 2.15.0, or whether despite the claim
> -- Found Osmium: /nix/store/z9bypxyfw8hcj9z1yhr1sh2j8qdwfnwg-libosmium-2.15.0/include (found suitable version "2.15.0", minimum required is "2.14.2")

those versions are just not compatible to each other. ([osmium-tool 1.10.0 has been released](https://github.com/osmcode/osmium-tool/releases/tag/v1.10.0) by upstream past Monday.)
