From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MinGW-W64 cross-compilation bug roundup
Date: Mon, 01 Apr 2019 21:09:34 +0000
Message-ID: <24984.c478748982@nixpkgs.nixlore.dev>
In-Reply-To: <24984@nixpkgs.nixlore.dev>
References: <24984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24984#issuecomment-478748982
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. So if I understand correctly, current nixpgs builds just one-stage gcc which leads to use of win32 threading model that doesn't support c++11.
Simply adding `--with-libraries=winpthread` to configureFlags in mingw-w64/default.nix and `--enable-threads=posix` doesn't help either because it tries to build it for build architecture, not host which leads to
```
libtool: link: x86_64-pc-mingw32-gcc -shared  src/.libs/libwinpthread_la-barrier.o src/.libs/libwinpthread_la-cond.o src/.libs/libwinpthread_la-misc.o src/.libs/libwinpthread_la-mutex.o src/.libs/libwinpthread_la-rwlock.o src/.libs/libwinpthread_la-spinlock.o src/.libs/libwinpthread_la-thread.o src/.libs/libwinpthread_la-ref.o src/.libs/libwinpthread_la-sem.o src/.libs/libwinpthread_la-sched.o src/.libs/libwinpthread_la-clock.o src/.libs/libwinpthread_la-nanosleep.o src/.libs/version.o   -L./fakelib  -g -O2 -no-pthread   -o .libs/libwinpthread-1.dll -Wl,--enable-auto-image-base -Xlinker --out-implib -Xlinker .libs/libwinpthread.dll.a
/nix/store/giwax7g45z90fb1lwvmbrl1db5bmaxb4-x86_64-pc-mingw32-binutils-2.31.1/bin/x86_64-pc-mingw32-ld: cannot find dllcrt2.o: No such file or directory
/nix/store/giwax7g45z90fb1lwvmbrl1db5bmaxb4-x86_64-pc-mingw32-binutils-2.31.1/bin/x86_64-pc-mingw32-ld: cannot find -lmingw32
/nix/store/giwax7g45z90fb1lwvmbrl1db5bmaxb4-x86_64-pc-mingw32-binutils-2.31.1/bin/x86_64-pc-mingw32-ld: cannot find -lmoldname
/nix/store/giwax7g45z90fb1lwvmbrl1db5bmaxb4-x86_64-pc-mingw32-binutils-2.31.1/bin/x86_64-pc-mingw32-ld: cannot find -lmingwex
/nix/store/giwax7g45z90fb1lwvmbrl1db5bmaxb4-x86_64-pc-mingw32-binutils-2.31.1/bin/x86_64-pc-mingw32-ld: cannot find -lmsvcrt
/nix/store/giwax7g45z90fb1lwvmbrl1db5bmaxb4-x86_64-pc-mingw32-binutils-2.31.1/bin/x86_64-pc-mingw32-ld: cannot find -ladvapi32
/nix/store/giwax7g45z90fb1lwvmbrl1db5bmaxb4-x86_64-pc-mingw32-binutils-2.31.1/bin/x86_64-pc-mingw32-ld: cannot find -lshell32
/nix/store/giwax7g45z90fb1lwvmbrl1db5bmaxb4-x86_64-pc-mingw32-binutils-2.31.1/bin/x86_64-pc-mingw32-ld: cannot find -luser32
/nix/store/giwax7g45z90fb1lwvmbrl1db5bmaxb4-x86_64-pc-mingw32-binutils-2.31.1/bin/x86_64-pc-mingw32-ld: cannot find -lkernel32
/nix/store/giwax7g45z90fb1lwvmbrl1db5bmaxb4-x86_64-pc-mingw32-binutils-2.31.1/bin/x86_64-pc-mingw32-ld: cannot find -lmingw32
/nix/store/giwax7g45z90fb1lwvmbrl1db5bmaxb4-x86_64-pc-mingw32-binutils-2.31.1/bin/x86_64-pc-mingw32-ld: cannot find -lmoldname
/nix/store/giwax7g45z90fb1lwvmbrl1db5bmaxb4-x86_64-pc-mingw32-binutils-2.31.1/bin/x86_64-pc-mingw32-ld: cannot find -lmingwex
/nix/store/giwax7g45z90fb1lwvmbrl1db5bmaxb4-x86_64-pc-mingw32-binutils-2.31.1/bin/x86_64-pc-mingw32-ld: cannot find -lmsvcrt
collect2: error: ld returned 1 exit status
make[4]: *** [Makefile:680: libwinpthread.la] Error 1
make[4]: Leaving directory '/build/mingw-w64-v6.0.0/mingw-w64-libraries/winpthreads'
```

So two-stage is needed, first stage to build current mingw-w64 that will be used to build winpthreads which will be used in second stage.

Correct? 

Is it feasable to do that with what currently is laid out in nixpgs (pkgs/os-specific/windows/...)?

I wish I knew more about nix syntax...
