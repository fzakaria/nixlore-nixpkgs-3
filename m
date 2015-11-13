From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R and OpenBLAS not buildable on MacOS X
Date: Fri, 13 Nov 2015 10:59:25 +0000
Message-ID: <10834.c156397603@nixpkgs.nixlore.dev>
In-Reply-To: <10834@nixpkgs.nixlore.dev>
References: <10834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10834#issuecomment-156397603
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, and there's also another problem with X. It's enabled by default, which of course is problematic on OSX.
So I'm trying with an R derivation overriden at configure phase with:

```
--with-ICU=no
--with-x=no
```

But then it fails when building and outputs:

```
make[3]: Entering directory '/private/var/folders/1t/88tpkbl51430cb1mzy3tx92w0000gn/T/nix-build-R-3.2.2.drv-1/R-3.2.2/src/unix'
/nix/store/k1fixzniy03pwdkqj5a7hv5rr0mzl12s-gfortran-5.1.0/bin/gcc -I. -I../../src/include -I../../src/include   -DHAVE_CONFIG_H   -fopenmp -fPIC  -g -O2  -c Rembedded.c -o Rembedded.o
/nix/store/k1fixzniy03pwdkqj5a7hv5rr0mzl12s-gfortran-5.1.0/bin/gcc -I. -I../../src/include -I../../src/include   -DHAVE_CONFIG_H   -fopenmp -fPIC  -g -O2  -c dynload.c -o dynload.o
/nix/store/k1fixzniy03pwdkqj5a7hv5rr0mzl12s-gfortran-5.1.0/bin/gcc -I. -I../../src/include -I../../src/include   -DHAVE_CONFIG_H   -fopenmp -fPIC  -g -O2  -c system.c -o system.o
/nix/store/k1fixzniy03pwdkqj5a7hv5rr0mzl12s-gfortran-5.1.0/bin/gcc -I. -I../../src/include -I../../src/include   -DHAVE_CONFIG_H   -fopenmp -fPIC  -g -O2  -c sys-unix.c -o sys-unix.o
/nix/store/k1fixzniy03pwdkqj5a7hv5rr0mzl12s-gfortran-5.1.0/bin/gcc -I. -I../../src/include -I../../src/include   -DHAVE_CONFIG_H   -fopenmp -fPIC  -g -O2  -c sys-std.c -o sys-std.o
/nix/store/k1fixzniy03pwdkqj5a7hv5rr0mzl12s-gfortran-5.1.0/bin/gcc -I. -I../../src/include -I../../src/include   -DHAVE_CONFIG_H   -fopenmp -fPIC  -g -O2  -c X11.c -o X11.o
sys-std.c: In function 'Rstd_ReadConsole':
sys-std.c:900:6: error: 'rl_readline_name' undeclared (first use in this function)
      rl_readline_name = "R";
```

EDIT: Ok, so adding `--with-readline=no` just for now. But now it's iconv.h that is missing, even when overriding to add libiconv to the buildInputs:

```
platform.c:3018:19: fatal error: iconv.h: No such file or directory
```
