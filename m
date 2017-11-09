From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcj fails to build on nixos unstable small
Date: Thu, 09 Nov 2017 18:32:10 +0000
Message-ID: <31447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31447
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Tried to upgrade my installation:
```
libtool: compile:  /tmp/nix-build-gcj-6.4.0.drv-0/build/./gcc/xgcc -shared-libgcc -B/tmp/nix-build-gcj-6.4.0.drv-0/build/./gcc -nostdinc++ -L/tmp/nix-build-gcj-6.4.0.drv-0/build/x86_64-unknown-linux-gnu/libstdc++-v3/src -L/tmp/nix-build-gcj-6.4.0.drv-0/build/x86_64-unknown-linux-gnu/libstdc++-v3/src/.libs -L/tmp/nix-build-gcj-6.4.0.drv-0/build/x86_64-unknown-linux-gnu/libstdc++-v3/libsupc++/.libs -O2 -I/nix/store/xd2mlzvlgmskbyyb33lz2vdq15k74xpr-glibc-2.26-75-dev/include -B/nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75/lib/ -idirafter /nix/store/xd2mlzvlgmskbyyb33lz2vdq15k74xpr-glibc-2.26-75-dev/include -idirafter /nix/store/dpza5shcrnf4m8rjsbxb34hf1vnppbbp-gcc-6.4.0/lib/gcc/x86_64-unknown-linux-gnu/6.4.0/include-fixed -Wl,-rpath,/lib -Wl,-L/nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75/lib -Wl,-rpath -Wl,/nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75/lib -Wl,-L/nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75/lib -Wl,-dynamic-linker -Wl,/nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75/lib/ld-linux-x86-64.so.2 -DHAVE_CONFIG_H -I. -I../../../gcc-6.4.0/libjava -I./include -I./gcj -I../../../gcc-6.4.0/libjava -Iinclude -I../../../gcc-6.4.0/libjava/include -I../../../gcc-6.4.0/libjava/classpath/include -Iclasspath/include -I../../../gcc-6.4.0/libjava/classpath/native/fdlibm -I../../../gcc-6.4.0/libjava/../boehm-gc/include -I../boehm-gc/include -I../../../gcc-6.4.0/libjava/libltdl -I../../../gcc-6.4.0/libjava/libltdl -I../../../gcc-6.4.0/libjava/.././libjava/../libgcc -I../../../gcc-6.4.0/libjava/../libffi/include -I../libffi/include -fno-rtti -fnon-call-exceptions -fdollars-in-identifiers -Wswitch-enum -D_FILE_OFFSET_BITS=64 -fomit-frame-pointer -Usun -Wextra -Wall -D_GNU_SOURCE -DPREFIX=\"/nix/store/mz7sdw8zl2wc3w88rhg90yfpab4kcqr7-gcj-6.4.0\" -DTOOLEXECLIBDIR=\"/nix/store/mz7sdw8zl2wc3w88rhg90yfpab4kcqr7-gcj-6.4.0/lib/../lib64\" -DJAVA_HOME=\"/nix/store/mz7sdw8zl2wc3w88rhg90yfpab4kcqr7-gcj-6.4.0/lib/jvm/jre\" -DBOOT_CLASS_PATH=\"/nix/store/mz7sdw8zl2wc3w88rhg90yfpab4kcqr7-gcj-6.4.0/lib/jvm/jre/lib/rt.jar\" -DJAVA_EXT_DIRS=\"/nix/store/mz7sdw8zl2wc3w88rhg90yfpab4kcqr7-gcj-6.4.0/share/java/ext\" -DGCJ_ENDORSED_DIRS=\"/nix/store/mz7sdw8zl2wc3w88rhg90yfpab4kcqr7-gcj-6.4.0/share/java/gcj-endorsed\" -DGCJ_VERSIONED_LIBDIR=\"/nix/store/mz7sdw8zl2wc3w88rhg90yfpab4kcqr7-gcj-6.4.0/lib/../lib64/gcj-6.4.0-17\" -DPATH_SEPARATOR=\":\" -DECJ_JAR_FILE=\"/nix/store/c9mji8anvz8sc4rrdlx8lngp7aiyifvs-ecj-4.3.jar\" -DLIBGCJ_DEFAULT_DATABASE=\"/nix/store/mz7sdw8zl2wc3w88rhg90yfpab4kcqr7-gcj-6.4.0/lib/../lib64/gcj-6.4.0-17/classmap.db\" -DLIBGCJ_DEFAULT_DATABASE_PATH_TAIL=\"gcj-6.4.0-17/classmap.db\" -fno-omit-frame-pointer -O2 -I/nix/store/xd2mlzvlgmskbyyb33lz2vdq15k74xpr-glibc-2.26-75-dev/include -B/nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75/lib/ -idirafter /nix/store/xd2mlzvlgmskbyyb33lz2vdq15k74xpr-glibc-2.26-75-dev/include -idirafter /nix/store/dpza5shcrnf4m8rjsbxb34hf1vnppbbp-gcc-6.4.0/lib/gcc/x86_64-unknown-linux-gnu/6.4.0/include-fixed -Wl,-rpath,/lib -Wl,-L/nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75/lib -Wl,-rpath -Wl,/nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75/lib -Wl,-L/nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75/lib -Wl,-dynamic-linker -Wl,/nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75/lib/ld-linux-x86-64.so.2 -MT prims.lo -MD -MP -MF .deps/prims.Tpo -c ../../../gcc-6.4.0/libjava/prims.cc  -fPIC -DPIC -o .libs/prims.o
In file included from ../../../gcc-6.4.0/libjava/prims.cc:26:0:
../../../gcc-6.4.0/libjava/prims.cc: In function 'void _Jv_catch_fpe(int, siginfo_t*, void*)':
./include/java-signal.h:32:26: error: invalid use of incomplete type 'struct _Jv_catch_fpe(int, siginfo_t*, void*)::ucontext'
   gregset_t &_gregs = _uc->uc_mcontext.gregs;    \
                          ^
../../../gcc-6.4.0/libjava/prims.cc:192:3: note: in expansion of macro 'HANDLE_DIVIDE_OVERFLOW'
   HANDLE_DIVIDE_OVERFLOW;
   ^~~~~~~~~~~~~~~~~~~~~~
./include/java-signal.h:31:10: note: forward declaration of 'struct _Jv_catch_fpe(int, siginfo_t*, void*)::ucontext'
   struct ucontext *_uc = (struct ucontext *)_p;    \
          ^
../../../gcc-6.4.0/libjava/prims.cc:192:3: note: in expansion of macro 'HANDLE_DIVIDE_OVERFLOW'
   HANDLE_DIVIDE_OVERFLOW;
   ^~~~~~~~~~~~~~~~~~~~~~
make[3]: *** [Makefile:9968: prims.lo] Error 1
make[3]: Leaving directory '/tmp/nix-build-gcj-6.4.0.drv-0/build/x86_64-unknown-linux-gnu/libjava'
make[2]: *** [Makefile:10281: all-recursive] Error 1
make[2]: Leaving directory '/tmp/nix-build-gcj-6.4.0.drv-0/build/x86_64-unknown-linux-gnu/libjava'
make[1]: *** [Makefile:18651: all-target-libjava] Error 2
make[1]: Leaving directory '/tmp/nix-build-gcj-6.4.0.drv-0/build'
make: *** [Makefile:21927: bootstrap] Error 2
builder for ‘/nix/store/sfnsm5lzd622hihczmyqscx694il36ad-gcj-6.4.0.drv’ failed with exit code 2
```
### Steps to reproduce

Use nixos unstable small
Try to get gcj running

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

`18.03pre119756.4db6d35891 (Impala)`

* Nix version: (run `nix-env --version`)

`nix-env (Nix) 1.11.15`

* Nixpkgs version: (run `nix-instantiate --eval "<nixpkgs>" -A lib.nixpkgsVersion`)

`"18.03pre119960.1b1cc34020"`

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

`build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31447
