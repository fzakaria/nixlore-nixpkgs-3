From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HHVM compilation failure on master
Date: Sun, 13 Mar 2016 19:39:33 +0000
Message-ID: <13898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13898
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build . -A hhvm` on master fails with the following error:

```
[ 58%] Building CXX object hphp/runtime/CMakeFiles/hphp_runtime_static.dir/base/runtime-option.cpp.o
[ 58%] Building CXX object hphp/runtime/CMakeFiles/hphp_runtime_static.dir/base/user-directory.cpp.o
[ 58%] Building CXX object hphp/runtime/CMakeFiles/hphp_runtime_static.dir/base/zend-printf.cpp.o
/tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp: In function 'void HPHP::appenddouble(HPHP::StringBuffer*, double, int, char, int, int, int, char, int)':
/tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp:696:19: error: 'isnan' was not declared in this scope
   if (isnan(number)) {
                   ^
/tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp:696:19: note: suggested alternative:
In file included from /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/random:38:0,
                 from /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/bits/stl_algo.h:66,
                 from /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/algorithm:62,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/third-party/folly/folly/FBVector.h:31,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/third-party/folly/folly/Format.h:31,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/util/assertions.h:28,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/util/low-ptr.h:20,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/types.h:23,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.h:21,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp:18:
/nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/cmath:632:5: note:   'std::isnan'
     isnan(_Tp __x)
     ^
/tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp:703:19: error: 'isinf' was not declared in this scope
   if (isinf(number)) {
                   ^
/tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp:703:19: note: suggested alternative:
In file included from /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/random:38:0,
                 from /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/bits/stl_algo.h:66,
                 from /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/algorithm:62,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/third-party/folly/folly/FBVector.h:31,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/third-party/folly/folly/Format.h:31,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/util/assertions.h:28,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/util/low-ptr.h:20,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/types.h:23,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.h:21,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp:18:
/nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/cmath:614:5: note:   'std::isinf'
     isinf(_Tp __x)
     ^
/tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp: In function 'int HPHP::xbuf_format_converter(char**, const char*, __va_list_tag*)':
/tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp:1397:27: error: 'isnan' was not declared in this scope
           if (isnan(fp_num)) {
                           ^
/tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp:1397:27: note: suggested alternative:
In file included from /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/random:38:0,
                 from /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/bits/stl_algo.h:66,
                 from /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/algorithm:62,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/third-party/folly/folly/FBVector.h:31,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/third-party/folly/folly/Format.h:31,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/util/assertions.h:28,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/util/low-ptr.h:20,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/types.h:23,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.h:21,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp:18:
/nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/cmath:632:5: note:   'std::isnan'
     isnan(_Tp __x)
     ^
/tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp:1400:34: error: 'isinf' was not declared in this scope
           } else if (isinf(fp_num)) {
                                  ^
/tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp:1400:34: note: suggested alternative:
In file included from /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/random:38:0,
                 from /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/bits/stl_algo.h:66,
                 from /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/algorithm:62,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/third-party/folly/folly/FBVector.h:31,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/third-party/folly/folly/Format.h:31,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/util/assertions.h:28,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/util/low-ptr.h:20,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/types.h:23,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.h:21,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp:18:
/nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/cmath:614:5: note:   'std::isinf'
     isinf(_Tp __x)
     ^
/tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp:1438:27: error: 'isnan' was not declared in this scope
           if (isnan(fp_num)) {
                           ^
/tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp:1438:27: note: suggested alternative:
In file included from /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/random:38:0,
                 from /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/bits/stl_algo.h:66,
                 from /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/algorithm:62,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/third-party/folly/folly/FBVector.h:31,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/third-party/folly/folly/Format.h:31,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/util/assertions.h:28,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/util/low-ptr.h:20,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/types.h:23,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.h:21,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp:18:
/nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/cmath:632:5: note:   'std::isnan'
     isnan(_Tp __x)
     ^
/tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp:1442:35: error: 'isinf' was not declared in this scope
            } else if (isinf(fp_num)) {
                                   ^
/tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp:1442:35: note: suggested alternative:
In file included from /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/random:38:0,
                 from /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/bits/stl_algo.h:66,
                 from /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/algorithm:62,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/third-party/folly/folly/FBVector.h:31,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/third-party/folly/folly/Format.h:31,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/util/assertions.h:28,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/util/low-ptr.h:20,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/types.h:23,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.h:21,
                 from /tmp/nix-build-hhvm-3.6.0.drv-0/hhvm-6ef13f2/hphp/runtime/base/zend-printf.cpp:18:
/nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/../../../../include/c++/4.9.3/cmath:614:5: note:   'std::isinf'
     isinf(_Tp __x)
     ^
hphp/runtime/CMakeFiles/hphp_runtime_static.dir/build.make:2996: recipe for target 'hphp/runtime/CMakeFiles/hphp_runtime_static.dir/base/zend-printf.cpp.o' failed
make[2]: *** [hphp/runtime/CMakeFiles/hphp_runtime_static.dir/base/zend-printf.cpp.o] Error 1
CMakeFiles/Makefile2:1705: recipe for target 'hphp/runtime/CMakeFiles/hphp_runtime_static.dir/all' failed
make[1]: *** [hphp/runtime/CMakeFiles/hphp_runtime_static.dir/all] Error 2
Makefile:127: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/rdqsaq7nkp2lx4d40askzhcj5naxhx4r-hhvm-3.6.0.drv’ failed with exit code 2
error: build of ‘/nix/store/rdqsaq7nkp2lx4d40askzhcj5naxhx4r-hhvm-3.6.0.drv’ failed
```

/cc @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13898
