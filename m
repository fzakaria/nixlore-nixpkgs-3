From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libstdc++5 broken on master
Date: Wed, 06 Jun 2018 21:48:23 +0000
Message-ID: <41585.c395224923@nixpkgs.nixlore.dev>
In-Reply-To: <41585@nixpkgs.nixlore.dev>
References: <41585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41585#issuecomment-395224923
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. For me it consistently fails (in `3b1e15140c5`) with

```
/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash ../libtool --tag=CXX --mode=link `/build/build/x86_64-unknown-linux-gnu/libstdc++-v3/testsuite_flags --build-cxx` -R `/build/build/gcc/xgcc -B/build/build/gcc/ -I/nix/store/blmb9js4g437r81j7b62fygcdbn7dcwn-glibc-2.27-dev/include -B/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib/ -idirafter /nix/store/blmb9js4g437r81j7b62fygcdbn7dcwn-glibc-2.27-dev/include -idirafter /nix/store/jbifj9j7jpycamc950i898msrxxj876k-gcc-7.3.0/lib/gcc/*/*/include-fixed -O2 -Wl,-L/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib -Wl,-rpath -Wl,/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib -Wl,-L/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib -Wl,-dynamic-linker -Wl,/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib/ld-linux-x86-64.so.2 -print-libgcc-file-name | sed 's,/[^/]*$,,'` -R /build/build/x86_64-unknown-linux-gnu/libstdc++-v3/src/.libs  -I/nix/store/blmb9js4g437r81j7b62fygcdbn7dcwn-glibc-2.27-dev/include -B/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib/ -idirafter /nix/store/blmb9js4g437r81j7b62fygcdbn7dcwn-glibc-2.27-dev/include -idirafter /nix/store/jbifj9j7jpycamc950i898msrxxj876k-gcc-7.3.0/lib/gcc/*/*/include-fixed -O2 -Wl,-L/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib -Wl,-rpath -Wl,/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib -Wl,-L/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib -Wl,-dynamic-linker -Wl,/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib/ld-linux-x86-64.so.2  -o abi_check  abi_check.o  -lm
mkdir .libs
/build/build/gcc/g++ -shared-libgcc -B/build/build/gcc/ -nostdinc++ -I/nix/store/blmb9js4g437r81j7b62fygcdbn7dcwn-glibc-2.27-dev/include -B/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib/ -idirafter /nix/store/blmb9js4g437r81j7b62fygcdbn7dcwn-glibc-2.27-dev/include -idirafter /nix/store/jbifj9j7jpycamc950i898msrxxj876k-gcc-7.3.0/lib/gcc/x86_64-unknown-linux-gnu/7.3.0/include-fixed -O2 -Wl,-L/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib -Wl,-rpath -Wl,/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib -Wl,-L/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib -Wl,-dynamic-linker -Wl,/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib/ld-linux-x86-64.so.2 -I/nix/store/blmb9js4g437r81j7b62fygcdbn7dcwn-glibc-2.27-dev/include -B/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib/ -idirafter /nix/store/blmb9js4g437r81j7b62fygcdbn7dcwn-glibc-2.27-dev/include -idirafter /nix/store/jbifj9j7jpycamc950i898msrxxj876k-gcc-7.3.0/lib/gcc/x86_64-unknown-linux-gnu/7.3.0/include-fixed -O2 -Wl,-L/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib -Wl,-rpath -Wl,/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib -Wl,-L/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib -Wl,-dynamic-linker -Wl,/nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib/ld-linux-x86-64.so.2 -o abi_check abi_check.o  -L/build/build/x86_64-unknown-linux-gnu/libstdc++-v3/src -L/build/build/x86_64-unknown-linux-gnu/libstdc++-v3/src/.libs -lm -Wl,--rpath -Wl,/build/build/gcc -Wl,--rpath -Wl,/build/build/x86_64-unknown-linux-gnu/libstdc++-v3/src/.libs
/nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/ld: abi_check: hidden symbol `fstat' in /nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/lib/libc_nonshared.a(fstat.oS) is referenced by DSO
/nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/ld: final link failed: Bad value
collect2: ld returned 1 exit status
make[3]: *** [Makefile:309: abi_check] Error 1
make[3]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libstdc++-v3/testsuite'
make[2]: *** [Makefile:287: all-recursive] Error 1
make[2]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libstdc++-v3'
make[1]: *** [Makefile:418: all-recursive-am] Error 2
make[1]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libstdc++-v3'
make: *** [Makefile:1456: all-target-libstdc++-v3] Error 2
```
