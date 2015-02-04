From: "tel" <tel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.gcc fails to build on OS X
Date: Wed, 04 Feb 2015 16:58:59 +0000
Message-ID: <6148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6148
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full log is [here](https://gist.github.com/tel/6795d62d1c54d7a3cbce). Abbreviated it's

```
$ nix-env -iA nixpkgs.gcc 2> gcc.log

[...]

building libstdc++-symbols.explist
perl /private/var/folders/lj/655x29_s66718hvw6bdcvy1w0000gn/T/nix-build-gcc-4.8.4.drv-0/gcc-4.8.4/libstdc++-v3/scripts/make_exports.pl \
  libstdc++-symbols.ver \
  .libs/compatibility.o .libs/compatibility-debug_list.o .libs/compatibility-debug_list-2.o .libs/compatibility-c++0x.o .libs/compatibility-atomic-c++0x.o .libs/compatibility-thread-c++0x.o .libs/compatibility-chrono.o \
 `echo  ../libsupc++/libsupc++convenience.la ../src/c++98/libc++98convenience.la ../src/c++11/libc++11convenience.la | \
    sed 's,/\([^/.]*\)\.la,/.libs/\1.a,g'` \
 > libstdc++-symbols.explist || (rm -f libstdc++-symbols.explist ; exit 1)
nm -P .libs/compatibility.o .libs/compatibility-debug_list.o .libs/compatibility-debug_list-2.o .libs/compatibility-c++0x.o .libs/compatibility-atomic-c++0x.o .libs/compatibility-thread-c++0x.o .libs/compatibility-chrono.o ../libsupc++/.libs/libsupc++convenience.a ../src/c++98/.libs/libc++98convenience.a ../src/c++11/.libs/libc++11convenience.a|Can't exec "c++filt": No such file or directory at /nix/store/j56d7hhhshcykma3bbfsb5zih8ckyqwm-perl-5.20.1/lib/perl5/5.20.1/IPC/Open3.pm line 280.
open2: exec of c++filt -_ failed at /private/var/folders/lj/655x29_s66718hvw6bdcvy1w0000gn/T/nix-build-gcc-4.8.4.drv-0/gcc-4.8.4/libstdc++-v3/scripts/make_exports.pl line 95.
warning: nm: no name list
warning: nm: no name list
make[6]: *** [libstdc++-symbols.explist] Error 1
make[6]: Leaving directory `/private/var/folders/lj/655x29_s66718hvw6bdcvy1w0000gn/T/nix-build-gcc-4.8.4.drv-0/build/x86_64-apple-darwin14.1.0/libstdc++-v3/src'
make[5]: *** [all-recursive] Error 1
make[5]: Leaving directory `/private/var/folders/lj/655x29_s66718hvw6bdcvy1w0000gn/T/nix-build-gcc-4.8.4.drv-0/build/x86_64-apple-darwin14.1.0/libstdc++-v3/src'
make[4]: *** [all-recursive] Error 1
make[4]: Leaving directory `/private/var/folders/lj/655x29_s66718hvw6bdcvy1w0000gn/T/nix-build-gcc-4.8.4.drv-0/build/x86_64-apple-darwin14.1.0/libstdc++-v3'
make[3]: *** [all] Error 2
make[3]: Leaving directory `/private/var/folders/lj/655x29_s66718hvw6bdcvy1w0000gn/T/nix-build-gcc-4.8.4.drv-0/build/x86_64-apple-darwin14.1.0/libstdc++-v3'
make[2]: *** [all-stage1-target-libstdc++-v3] Error 2
make[2]: Leaving directory `/private/var/folders/lj/655x29_s66718hvw6bdcvy1w0000gn/T/nix-build-gcc-4.8.4.drv-0/build'
make[1]: *** [stage1-bubble] Error 2
make[1]: Leaving directory `/private/var/folders/lj/655x29_s66718hvw6bdcvy1w0000gn/T/nix-build-gcc-4.8.4.drv-0/build'
make: *** [bootstrap] Error 2
builder for ‘/nix/store/2hykvq6nlbcjkvgz757lb729slslgk6r-gcc-4.8.4.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/0bq7kidq56r16gvj8xx07wwsnrpb72mc-gcc-wrapper-4.8.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/0bq7kidq56r16gvj8xx07wwsnrpb72mc-gcc-wrapper-4.8.4.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6148
