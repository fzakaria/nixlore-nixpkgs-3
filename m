From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building gfortran fails on darwin
Date: Wed, 08 Apr 2015 09:48:27 +0000
Message-ID: <7261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7261
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to install gfortran and got the following.

```
perl /private/tmp/nix-build-gfortran-4.8.4.drv-0/gcc-4.8.4/libstdc++-v3/scripts/make_exports.pl \
  libstdc++-symbols.ver \
  .libs/compatibility.o .libs/compatibility-debug_list.o .libs/compatibility-debug_list-2.o .libs/compatibility-c++0x.o .libs/compatibility-atomic-c++0x.o .libs/compatibility-thread-c++0x.o .libs/compatibility-chrono.o \
 `echo  ../libsupc++/libsupc++convenience.la ../src/c++98/libc++98convenience.la ../src/c++11/libc++11convenience.la | \
    sed 's,/\([^/.]*\)\.la,/.libs/\1.a,g'` \
 > libstdc++-symbols.explist || (rm -f libstdc++-symbols.explist ; exit 1)
nm -P .libs/compatibility.o .libs/compatibility-debug_list.o .libs/compatibility-debug_list-2.o .libs/compatibility-c++0x.o .libs/compatibility-atomic-c++0x.o .libs/compatibility-thread-c++0x.o .libs/compatibility-chrono.o ../libsupc++/.libs/libsupc++convenience.a ../src/c++98/.libs/libc++98convenience.a ../src/c++11/.libs/libc++11convenience.a|Can't exec "c++filt": No such file or directory at /nix/store/qq0l5mw239blnwiw6qndafj6wikknn0w-perl-5.20.1/lib/perl5/5.20.1/IPC/Open3.pm line 280.
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
open2: exec of c++filt -_ failed at /private/tmp/nix-build-gfortran-4.8.4.drv-0/gcc-4.8.4/libstdc++-v3/scripts/make_exports.pl line 95.
Makefile:889: recipe for target 'libstdc++-symbols.explist' failed
make[6]: *** [libstdc++-symbols.explist] Error 1
make[6]: Leaving directory '/private/tmp/nix-build-gfortran-4.8.4.drv-0/build/x86_64-apple-darwin14.1.0/libstdc++-v3/src'
Makefile:575: recipe for target 'all-recursive' failed
make[5]: *** [all-recursive] Error 1
make[5]: Leaving directory '/private/tmp/nix-build-gfortran-4.8.4.drv-0/build/x86_64-apple-darwin14.1.0/libstdc++-v3/src'
Makefile:480: recipe for target 'all-recursive' failed
make[4]: *** [all-recursive] Error 1
make[4]: Leaving directory '/private/tmp/nix-build-gfortran-4.8.4.drv-0/build/x86_64-apple-darwin14.1.0/libstdc++-v3'
Makefile:386: recipe for target 'all' failed
make[3]: *** [all] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-gfortran-4.8.4.drv-0/build/x86_64-apple-darwin14.1.0/libstdc++-v3'
Makefile:11495: recipe for target 'all-stage1-target-libstdc++-v3' failed
make[2]: *** [all-stage1-target-libstdc++-v3] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-gfortran-4.8.4.drv-0/build'
Makefile:18418: recipe for target 'stage1-bubble' failed
make[1]: *** [stage1-bubble] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-gfortran-4.8.4.drv-0/build'
Makefile:18706: recipe for target 'bootstrap' failed
make: *** [bootstrap] Error 2
builder for ‘/nix/store/p85l116bc5qrfbvg7nnxs2vllx8pcrsf-gfortran-4.8.4.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/0nd7c1c816cd9fvar77ah9hkwa893gf8-gfortran-wrapper-4.8.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/0nd7c1c816cd9fvar77ah9hkwa893gf8-gfortran-wrapper-4.8.4.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7261
