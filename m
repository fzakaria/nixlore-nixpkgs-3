From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Fri, 20 Mar 2020 08:38:46 +0000
Message-ID: <82939.c601588114@nixpkgs.nixlore.dev>
In-Reply-To: <82939@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#issuecomment-601588114
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having some problems compiling `bctoolbox`:
```
nix-build '<nixpkgs>' -A bctoolbox
```
Gives the following output:
```
these derivations will be built:
  /nix/store/y4zn2vsin7sryvxhxg84skppas9rryd2-bctoolbox-4.3.1.drv
building '/nix/store/y4zn2vsin7sryvxhxg84skppas9rryd2-bctoolbox-4.3.1.drv'...
unpacking sources
unpacking source archive /nix/store/cnl3gl9iharblvxqzr7y88xnxzcz3wzf-bctoolbox-4.3.1.tar.gz
source root is bctoolbox-4.3.1
setting SOURCE_DATE_EPOCH to timestamp 1580377471 of file bctoolbox-4.3.1/tester/port.c
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/rvm6jcq282y53wz83m83lcy3x3anmx7m-bctoolbox-4.3.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/rvm6jcq282y53wz83m83lcy3x3anmx7m-bctoolbox-4.3.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/rvm6jcq282y53wz83m83lcy3x3anmx7m-bctoolbox-4.3.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/rvm6jcq282y53wz83m83lcy3x3anmx7m-bctoolbox-4.3.1/share/doc/ -DCMAKE_INSTALL_INFODIR=/nix/store/rvm6jcq282y53wz83m83lcy3x3anmx7m-bctoolbox-4.3.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/rvm6jcq282y53wz83m83lcy3x3anmx7m-bctoolbox-4.3.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/rvm6jcq282y53wz83m83lcy3x3anmx7m-bctoolbox-4.3.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/rvm6jcq282y53wz83m83lcy3x3anmx7m-bctoolbox-4.3.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/rvm6jcq282y53wz83m83lcy3x3anmx7m-bctoolbox-4.3.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/rvm6jcq282y53wz83m83lcy3x3anmx7m-bctoolbox-4.3.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/rvm6jcq282y53wz83m83lcy3x3anmx7m-bctoolbox-4.3.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_OSX_ARCHITECTURES=x86_64 -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/strip -DCMAKE_RANLIB=/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ranlib -DCMAKE_AR=/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/rvm6jcq282y53wz83m83lcy3x3anmx7m-bctoolbox-4.3.1 -DENABLE_STATIC=NO
-- The C compiler identification is GNU 9.2.0
-- The CXX compiler identification is GNU 9.2.0
-- Check for working C compiler: /nix/store/35hd6lq59a4926n6c0rfra8dffkrp2pg-gcc-wrapper-9.2.0/bin/gcc
-- Check for working C compiler: /nix/store/35hd6lq59a4926n6c0rfra8dffkrp2pg-gcc-wrapper-9.2.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/35hd6lq59a4926n6c0rfra8dffkrp2pg-gcc-wrapper-9.2.0/bin/g++
-- Check for working CXX compiler: /nix/store/35hd6lq59a4926n6c0rfra8dffkrp2pg-gcc-wrapper-9.2.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Setting install rpath to /nix/store/rvm6jcq282y53wz83m83lcy3x3anmx7m-bctoolbox-4.3.1/lib
-- Looking for mbedtls_ssl_init
-- Looking for mbedtls_ssl_init - found
-- Looking for mbedtls_ssl_get_dtls_srtp_protection_profile
-- Looking for mbedtls_ssl_get_dtls_srtp_protection_profile - not found
-- Found MbedTLS: /nix/store/xw3mqvbsmf6xmc4czc1p25bgfpx22603-mbedtls-2.16.3/include
-- Using mbedTLS
-- Could NOT find Decaf (missing: Decaf_DIR)
-- DTLS SRTP not available
-- Looking for CU_get_suite
-- Looking for CU_get_suite - found
-- Looking for CU_curses_run_tests
-- Looking for CU_curses_run_tests - not found
-- Looking for CU_set_trace_handler
-- Looking for CU_set_trace_handler - found
-- Looking for pthread.h
-- Looking for pthread.h - found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Failed
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Found Threads: TRUE
-- Looking for clock_gettime in rt
-- Looking for clock_gettime in rt - found
-- Looking for dladdr in dl
-- Looking for dladdr in dl - found
-- Looking for execinfo.h
-- Looking for execinfo.h - found
-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY


-- Build files have been written to: /build/bctoolbox-4.3.1/build
cmake: enabled parallel building
building
build flags: -j8 -l8 SHELL=/nix/store/4b6f6apsk9k9649iml240w4by5qxli7h-bash-4.4-p23/bin/bash
Scanning dependencies of target bctoolbox
[ 13%] Building C object src/CMakeFiles/bctoolbox.dir/crypto/crypto.c.o
[ 13%] Building C object src/CMakeFiles/bctoolbox.dir/containers/list.c.o
[ 13%] Building C object src/CMakeFiles/bctoolbox.dir/logging/logging.c.o
[ 21%] Building C object src/CMakeFiles/bctoolbox.dir/utils/port.c.o
[ 26%] Building C object src/CMakeFiles/bctoolbox.dir/vconnect.c.o
[ 30%] Building C object src/CMakeFiles/bctoolbox.dir/vfs.c.o
[ 30%] Building C object src/CMakeFiles/bctoolbox.dir/parser.c.o
[ 34%] Building C object src/CMakeFiles/bctoolbox.dir/crypto/mbedtls.c.o
[ 39%] Building CXX object src/CMakeFiles/bctoolbox.dir/containers/map.cc.o
[ 43%] Building CXX object src/CMakeFiles/bctoolbox.dir/conversion/charconv_encoding.cc.o
[ 47%] Building CXX object src/CMakeFiles/bctoolbox.dir/utils/exception.cc.o
[ 52%] Building CXX object src/CMakeFiles/bctoolbox.dir/utils/regex.cc.o
[ 56%] Building CXX object src/CMakeFiles/bctoolbox.dir/conversion/charconv.cc.o
[ 60%] Building CXX object src/CMakeFiles/bctoolbox.dir/crypto/ecc.cc.o
[ 65%] Linking CXX shared library libbctoolbox.so
[ 65%] Built target bctoolbox
Scanning dependencies of target bctoolbox-tester
[ 69%] Building C object src/CMakeFiles/bctoolbox-tester.dir/tester.c.o
/build/bctoolbox-4.3.1/src/tester.c: In function 'bc_tester_run_tests':
/build/bctoolbox-4.3.1/src/tester.c:836:5: error: implicit declaration of function 'CU_automated_enable_partial_junit'; did you mean 'CU_automated_enable_junit_xml'? [-Werror=implicit-function-declaration]
  836 |     CU_automated_enable_partial_junit(TRUE);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |     CU_automated_enable_junit_xml
cc1: all warnings being treated as errors
make[2]: *** [src/CMakeFiles/bctoolbox-tester.dir/build.make:63: src/CMakeFiles/bctoolbox-tester.dir/tester.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:138: src/CMakeFiles/bctoolbox-tester.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/y4zn2vsin7sryvxhxg84skppas9rryd2-bctoolbox-4.3.1.drv' failed with exit code 2
error: build of '/nix/store/y4zn2vsin7sryvxhxg84skppas9rryd2-bctoolbox-4.3.1.drv' failed
```
The relevant lines:
```
/build/bctoolbox-4.3.1/src/tester.c: In function 'bc_tester_run_tests':
/build/bctoolbox-4.3.1/src/tester.c:836:5: error: implicit declaration of function 'CU_automated_enable_partial_junit'; did you mean 'CU_automated_enable_junit_xml'? [-Werror=implicit-function-declaration]
  836 |     CU_automated_enable_partial_junit(TRUE);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |     CU_automated_enable_junit_xml
```
Somehow the builder doesn't seem to find stuff from `bcunit` although it's in `nativeBuildInputs`. Any ideas?
