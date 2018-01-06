From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: Fix glib-networking for macOS
Date: Sat, 06 Jan 2018 11:25:18 +0000
Message-ID: <33459.c355740716@nixpkgs.nixlore.dev>
In-Reply-To: <33459@nixpkgs.nixlore.dev>
References: <33459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33459#issuecomment-355740716
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.SystemConfiguration` to `buildInputs` and then it goes looking for `JavaScriptCore.h`:
```
$ nix-build ./nixpkgs -A libproxy
these derivations will be built:
  /nix/store/8mqvdr5l2s51ncgjmd5gw7palwpnwq8y-libproxy-0.4.15.drv
building path(s) ‘/nix/store/2a33ms2b7c2lisxpvbgdy8axpfznd7d2-libproxy-0.4.15-dev’, ‘/nix/store/dw1zl6dmyarg1iaxh7xpml79msmh0fvd-libproxy-0.4.15’
unpacking sources
unpacking source archive /nix/store/25m3x30kpc27v6i2mivjjyip03222xj1-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/2a33ms2b7c2lisxpvbgdy8axpfznd7d2-libproxy-0.4.15-dev/include -DCMAKE_INSTALL_LIBDIR=/nix/store/dw1zl6dmyarg1iaxh7xpml79msmh0fvd-libproxy-0.4.15/lib -DCMAKE_INSTALL_NAME_DIR=/nix/store/dw1zl6dmyarg1iaxh7xpml79msmh0fvd-libproxy-0.4.15/lib -DCMAKE_INSTALL_PREFIX=/nix/store/dw1zl6dmyarg1iaxh7xpml79msmh0fvd-libproxy-0.4.15 -DMP_MACOSX=OFF -DWITH_WEBKIT=OFF -DWITH_WEBKIT3=OFF -DPYTHON2_SITEPKG_DIR=/nix/store/dw1zl6dmyarg1iaxh7xpml79msmh0fvd-libproxy-0.4.15/lib/python2.7/site-packages -DPYTHON3_SITEPKG_DIR=/nix/store/dw1zl6dmyarg1iaxh7xpml79msmh0fvd-libproxy-0.4.15/lib/python3.6/site-packages
-- The C compiler identification is Clang 4.0.1
-- The CXX compiler identification is Clang 4.0.1
-- Check for working C compiler: /nix/store/61plv8rx9jvjzk8awp7cxv42gy4g41a6-clang-wrapper-4.0.1/bin/clang
-- Check for working C compiler: /nix/store/61plv8rx9jvjzk8awp7cxv42gy4g41a6-clang-wrapper-4.0.1/bin/clang -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/61plv8rx9jvjzk8awp7cxv42gy4g41a6-clang-wrapper-4.0.1/bin/clang++
-- Check for working CXX compiler: /nix/store/61plv8rx9jvjzk8awp7cxv42gy4g41a6-clang-wrapper-4.0.1/bin/clang++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Building with bundled libmodman
-- Found Python2Interp: /nix/store/wg2wkr5j9xy3wr8r8dqvvj2wgygcvrvl-python-2.7.14/bin/python (found version "2.7.14") 
-- Using PYTHON2_SITEPKG_DIR=/nix/store/dw1zl6dmyarg1iaxh7xpml79msmh0fvd-libproxy-0.4.15/lib/python2.7/site-packages
-- Found Python3Interp: /nix/store/wqx2vx0cxqlmii5h907nkmgpi0p4n7vn-python3-3.6.4/bin/python3.6  
-- Using PYTHON3_SITEPKG_DIR=/nix/store/dw1zl6dmyarg1iaxh7xpml79msmh0fvd-libproxy-0.4.15/lib/python3.6/site-packages
-- Could NOT find Perl (missing: PERL_EXECUTABLE) 
-- Could NOT find Perl (missing: PERL_EXECUTABLE) 
-- Could NOT find PerlLibs (missing: PERL_LIBRARY PERL_INCLUDE_PATH) 
MODULES TO BUILD:
		config_envvar
		config_sysconfig
		config_gnome
		config_gnome3
	m	config_kde
	*	config_macosx
		config_w32reg
	*	ignore_domain
	*	ignore_hostname
	*	ignore_ip
		network_networkmanager
		pacrunner_mozjs
		pacrunner_natus
	*	pacrunner_webkit
	*	wpad_dns_alias

-- Configuring done
CMake Warning (dev):
  Policy CMP0042 is not set: MACOSX_RPATH is enabled by default.  Run "cmake
  --help-policy CMP0042" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

  MACOSX_RPATH is not specified for the following targets:

   libproxy

This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev):
  Policy CMP0068 is not set: RPATH settings on macOS do not affect
  install_name.  Run "cmake --help-policy CMP0068" for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

  For compatibility with older versions of CMake, the install_name fields for
  the following targets are still affected by RPATH settings:

   libproxy

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_LIBDIR
    MP_MACOSX
    WITH_WEBKIT


-- Build files have been written to: /private/var/folders/fg/y5gns8p14ggc90xrdwy30d2h0000gn/T/nix-build-libproxy-0.4.15.drv-0/source/build
cmake: enabled parallel building
building
build flags: -j1 -l1 SHELL=/nix/store/hiv85an0qyzj6ps88f5pvkbbdj8238nj-bash-4.4-p12/bin/bash
Scanning dependencies of target modman
[  1%] Building CXX object libmodman/CMakeFiles/modman.dir/module_manager.cpp.o
[  3%] Linking CXX static library libmodman.a
[  3%] Built target modman
Scanning dependencies of target condition_one
[  5%] Building CXX object libmodman/test/CMakeFiles/condition_one.dir/condition_one.cpp.o
[  6%] Linking CXX shared module modules/condition/condition_one.so
[  6%] Built target condition_one
Scanning dependencies of target condition_two
[  8%] Building CXX object libmodman/test/CMakeFiles/condition_two.dir/condition_two.cpp.o
[ 10%] Linking CXX shared module modules/condition/condition_two.so
[ 10%] Built target condition_two
Scanning dependencies of target symbol
[ 12%] Building CXX object libmodman/test/CMakeFiles/symbol.dir/main.cpp.o
/private/var/folders/fg/y5gns8p14ggc90xrdwy30d2h0000gn/T/nix-build-libproxy-0.4.15.drv-0/source/libmodman/test/main.cpp:63:22: warning: expression with side effects will be evaluated despite being used as an operand to 'typeid' [-Wpotentially-evaluated-expression]
                if (!strstr(typeid(*(exts[i])).name(), argv[i+2])) {
                                   ^
/private/var/folders/fg/y5gns8p14ggc90xrdwy30d2h0000gn/T/nix-build-libproxy-0.4.15.drv-0/source/libmodman/test/main.cpp:66:28: warning: expression with side effects will be evaluated despite being used as an operand to 'typeid' [-Wpotentially-evaluated-expression]
                                cout << "\t" << typeid(*(exts[j])).name() << endl;
                                                       ^
2 warnings generated.
[ 13%] Linking CXX executable symbol
[ 13%] Built target symbol
Scanning dependencies of target sorted
[ 15%] Building CXX object libmodman/test/CMakeFiles/sorted.dir/main.cpp.o
/private/var/folders/fg/y5gns8p14ggc90xrdwy30d2h0000gn/T/nix-build-libproxy-0.4.15.drv-0/source/libmodman/test/main.cpp:63:22: warning: expression with side effects will be evaluated despite being used as an operand to 'typeid' [-Wpotentially-evaluated-expression]
                if (!strstr(typeid(*(exts[i])).name(), argv[i+2])) {
                                   ^
/private/var/folders/fg/y5gns8p14ggc90xrdwy30d2h0000gn/T/nix-build-libproxy-0.4.15.drv-0/source/libmodman/test/main.cpp:66:28: warning: expression with side effects will be evaluated despite being used as an operand to 'typeid' [-Wpotentially-evaluated-expression]
                                cout << "\t" << typeid(*(exts[j])).name() << endl;
                                                       ^
2 warnings generated.
[ 17%] Linking CXX executable sorted
[ 17%] Built target sorted
Scanning dependencies of target singleton
[ 18%] Building CXX object libmodman/test/CMakeFiles/singleton.dir/main.cpp.o
/private/var/folders/fg/y5gns8p14ggc90xrdwy30d2h0000gn/T/nix-build-libproxy-0.4.15.drv-0/source/libmodman/test/main.cpp:63:22: warning: expression with side effects will be evaluated despite being used as an operand to 'typeid' [-Wpotentially-evaluated-expression]
                if (!strstr(typeid(*(exts[i])).name(), argv[i+2])) {
                                   ^
/private/var/folders/fg/y5gns8p14ggc90xrdwy30d2h0000gn/T/nix-build-libproxy-0.4.15.drv-0/source/libmodman/test/main.cpp:66:28: warning: expression with side effects will be evaluated despite being used as an operand to 'typeid' [-Wpotentially-evaluated-expression]
                                cout << "\t" << typeid(*(exts[j])).name() << endl;
                                                       ^
2 warnings generated.
[ 20%] Linking CXX executable singleton
[ 20%] Built target singleton
Scanning dependencies of target condition
[ 22%] Building CXX object libmodman/test/CMakeFiles/condition.dir/main.cpp.o
/private/var/folders/fg/y5gns8p14ggc90xrdwy30d2h0000gn/T/nix-build-libproxy-0.4.15.drv-0/source/libmodman/test/main.cpp:63:22: warning: expression with side effects will be evaluated despite being used as an operand to 'typeid' [-Wpotentially-evaluated-expression]
                if (!strstr(typeid(*(exts[i])).name(), argv[i+2])) {
                                   ^
/private/var/folders/fg/y5gns8p14ggc90xrdwy30d2h0000gn/T/nix-build-libproxy-0.4.15.drv-0/source/libmodman/test/main.cpp:66:28: warning: expression with side effects will be evaluated despite being used as an operand to 'typeid' [-Wpotentially-evaluated-expression]
                                cout << "\t" << typeid(*(exts[j])).name() << endl;
                                                       ^
2 warnings generated.
[ 24%] Linking CXX executable condition
[ 24%] Built target condition
Scanning dependencies of target symbol_two
[ 25%] Building CXX object libmodman/test/CMakeFiles/symbol_two.dir/symbol_two.cpp.o
[ 27%] Linking CXX shared module modules/symbol/symbol_two.so
[ 27%] Built target symbol_two
Scanning dependencies of target sorted_two
[ 29%] Building CXX object libmodman/test/CMakeFiles/sorted_two.dir/sorted_two.cpp.o
[ 31%] Linking CXX shared module modules/sorted/sorted_two.so
[ 31%] Built target sorted_two
Scanning dependencies of target builtin_one
[ 32%] Building CXX object libmodman/test/CMakeFiles/builtin_one.dir/builtin_one.cpp.o
[ 34%] Linking CXX shared module modules/builtin/builtin_one.so
[ 34%] Built target builtin_one
Scanning dependencies of target builtin
[ 36%] Building CXX object libmodman/test/CMakeFiles/builtin.dir/builtin.cpp.o
[ 37%] Building CXX object libmodman/test/CMakeFiles/builtin.dir/builtin_one.cpp.o
[ 39%] Linking CXX executable builtin
[ 39%] Built target builtin
Scanning dependencies of target symbol_one
[ 41%] Building CXX object libmodman/test/CMakeFiles/symbol_one.dir/symbol_one.cpp.o
[ 43%] Linking CXX shared module modules/symbol/symbol_one.so
[ 43%] Built target symbol_one
Scanning dependencies of target singleton_one
[ 44%] Building CXX object libmodman/test/CMakeFiles/singleton_one.dir/singleton_one.cpp.o
[ 46%] Linking CXX shared module modules/singleton/singleton_one.so
[ 46%] Built target singleton_one
Scanning dependencies of target sorted_one
[ 48%] Building CXX object libmodman/test/CMakeFiles/sorted_one.dir/sorted_one.cpp.o
[ 50%] Linking CXX shared module modules/sorted/sorted_one.so
[ 50%] Built target sorted_one
Scanning dependencies of target symbollnk
[ 51%] Building CXX object libmodman/test/CMakeFiles/symbollnk.dir/main.cpp.o
/private/var/folders/fg/y5gns8p14ggc90xrdwy30d2h0000gn/T/nix-build-libproxy-0.4.15.drv-0/source/libmodman/test/main.cpp:63:22: warning: expression with side effects will be evaluated despite being used as an operand to 'typeid' [-Wpotentially-evaluated-expression]
                if (!strstr(typeid(*(exts[i])).name(), argv[i+2])) {
                                   ^
/private/var/folders/fg/y5gns8p14ggc90xrdwy30d2h0000gn/T/nix-build-libproxy-0.4.15.drv-0/source/libmodman/test/main.cpp:66:28: warning: expression with side effects will be evaluated despite being used as an operand to 'typeid' [-Wpotentially-evaluated-expression]
                                cout << "\t" << typeid(*(exts[j])).name() << endl;
                                                       ^
2 warnings generated.
[ 53%] Linking CXX executable symbollnk
[ 53%] Built target symbollnk
Scanning dependencies of target singleton_two
[ 55%] Building CXX object libmodman/test/CMakeFiles/singleton_two.dir/singleton_two.cpp.o
[ 56%] Linking CXX shared module modules/singleton/singleton_two.so
[ 56%] Built target singleton_two
Scanning dependencies of target libproxy
[ 58%] Building CXX object libproxy/CMakeFiles/libproxy.dir/extension_config.cpp.o
[ 60%] Building CXX object libproxy/CMakeFiles/libproxy.dir/extension_pacrunner.cpp.o
[ 62%] Building CXX object libproxy/CMakeFiles/libproxy.dir/extension_wpad.cpp.o
[ 63%] Building CXX object libproxy/CMakeFiles/libproxy.dir/proxy.cpp.o
/private/var/folders/fg/y5gns8p14ggc90xrdwy30d2h0000gn/T/nix-build-libproxy-0.4.15.drv-0/source/libproxy/proxy.cpp:328:54: warning: expression with side effects will be evaluated despite being used as an operand to 'typeid' [-Wpotentially-evaluated-expression]
                                if (debug) cerr << "WPAD search via: " << typeid(**i).name() << endl;
                                                                                 ^
/private/var/folders/fg/y5gns8p14ggc90xrdwy30d2h0000gn/T/nix-build-libproxy-0.4.15.drv-0/source/libproxy/proxy.cpp:352:57: warning: expression with side effects will be evaluated despite being used as an operand to 'typeid' [-Wpotentially-evaluated-expression]
                                                        if (debug) cerr << "WPAD search via: " << typeid(**i).name() << endl;
                                                                                                         ^
/private/var/folders/fg/y5gns8p14ggc90xrdwy30d2h0000gn/T/nix-build-libproxy-0.4.15.drv-0/source/libproxy/proxy.cpp:418:52: warning: expression with side effects will be evaluated despite being used as an operand to 'typeid' [-Wpotentially-evaluated-expression]
                if (debug) cerr << "Using pacrunner: " << typeid(*pacrunners[0]).name() << endl;
                                                                 ^
3 warnings generated.
[ 65%] Building CXX object libproxy/CMakeFiles/libproxy.dir/url.cpp.o
[ 67%] Building CXX object libproxy/CMakeFiles/libproxy.dir/modules/config_macosx.cpp.o
[ 68%] Building CXX object libproxy/CMakeFiles/libproxy.dir/modules/ignore_domain.cpp.o
[ 70%] Building CXX object libproxy/CMakeFiles/libproxy.dir/modules/ignore_hostname.cpp.o
[ 72%] Building CXX object libproxy/CMakeFiles/libproxy.dir/modules/ignore_ip.cpp.o
[ 74%] Building CXX object libproxy/CMakeFiles/libproxy.dir/modules/pacrunner_webkit.cpp.o
/private/var/folders/fg/y5gns8p14ggc90xrdwy30d2h0000gn/T/nix-build-libproxy-0.4.15.drv-0/source/libproxy/modules/pacrunner_webkit.cpp:27:10: fatal error: 'JavaScriptCore/JavaScriptCore.h' file not found
#include <JavaScriptCore/JavaScriptCore.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [libproxy/CMakeFiles/libproxy.dir/build.make:279: libproxy/CMakeFiles/libproxy.dir/modules/pacrunner_webkit.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1722: libproxy/CMakeFiles/libproxy.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for ‘/nix/store/8mqvdr5l2s51ncgjmd5gw7palwpnwq8y-libproxy-0.4.15.drv’ failed with exit code 2
```
