From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Gambit and Gerbil, fix #78921
Date: Wed, 26 Feb 2020 21:47:41 +0000
Message-ID: <80224.rc384786709@nixpkgs.nixlore.dev>
In-Reply-To: <80224.patch.0d422d500766@nixpkgs.nixlore.dev>
References: <80224@nixpkgs.nixlore.dev> <80224.patch.0d422d500766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80224#discussion_r384786709
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -7,38 +19,48 @@ stdenv.mkDerivation rec {
> [...]
> -      #--enable-inline-jumps
> -      #--enable-char-size=1" ; default is 4
> -    )
> -    ./configure ''${options[@]}
> +    # OS-specific paths are hardcoded in ./configure
> +    substituteInPlace config.status \
> +      --replace /usr/local/opt/openssl/lib "${openssl}/lib" \
> +      --replace /usr/local/opt/openssl@1.1/lib "${openssl}/lib"

```suggestion
      --replace /usr/local/opt/openssl/lib "${openssl.out}/lib" \
      --replace /usr/local/opt/openssl@1.1/lib "${openssl.out}/lib"
```
Without this suggestion:
```
jfelice@crunch /tmp
$ gsc -verbose -exe foo.scm
Parsing:
  "expr"
  "expr"

Compiling:

Dumping:
  #<primitive foo#>

Compilation finished.
/nix/store/1kn7fi3hhi33jms3113riyzwyn2yqpqd-gcc-wrapper-9.2.0/bin/gcc  -Os    -Wno-unused -Wno-write-strings -Wdisabled-optimization -fwrapv -fno-strict-aliasing -fno-trapping-math -fno-math-errno -fschedule-insns2 -fmodulo-sched -freschedule-modulo-scheduled-loops -fomit-frame-pointer -fPIC -fno-common -mpc64   -D___SINGLE_HOST  -I"/nix/store/6w4rkrclxcdivy9jhc25zx6l166g2a13-gambit-4.9.3/include" -c -o "foo.o"  foo.c
/nix/store/1kn7fi3hhi33jms3113riyzwyn2yqpqd-gcc-wrapper-9.2.0/bin/gcc  -Os    -Wno-unused -Wno-write-strings -Wdisabled-optimization -fwrapv -fno-strict-aliasing -fno-trapping-math -fno-math-errno -fschedule-insns2 -fmodulo-sched -freschedule-modulo-scheduled-loops -fomit-frame-pointer -fPIC -fno-common -mpc64   -D___SINGLE_HOST  -I"/nix/store/6w4rkrclxcdivy9jhc25zx6l166g2a13-gambit-4.9.3/include" -c -o "foo_.o"  foo_.c
/nix/store/1kn7fi3hhi33jms3113riyzwyn2yqpqd-gcc-wrapper-9.2.0/bin/gcc     -Wno-unused -Wno-write-strings -Wdisabled-optimization -fwrapv -fno-strict-aliasing -fno-trapping-math -fno-math-errno -fschedule-insns2 -fmodulo-sched -freschedule-modulo-scheduled-loops -fomit-frame-pointer -fPIC -fno-common -mpc64   -rdynamic  -D___SINGLE_HOST  -I"/nix/store/6w4rkrclxcdivy9jhc25zx6l166g2a13-gambit-4.9.3/include"  -o "foo"   foo_.o foo.o "/nix/store/6w4rkrclxcdivy9jhc25zx6l166g2a13-gambit-4.9.3/lib/libgambit.so" -lutil -ldl -lm  -L/nix/store/7i3k8k854al6ci160syrq2xld97kz4ci-openssl-1.1.1d-bin/lib -lssl -lcrypto
/nix/store/ffi3j388c39qbbskfqg1zw0x2lmbzhnk-binutils-2.31.1/bin/ld: cannot find -lssl
/nix/store/ffi3j388c39qbbskfqg1zw0x2lmbzhnk-binutils-2.31.1/bin/ld: cannot find -lcrypto
collect2: error: ld returned 1 exit status
*** ERROR IN ##main -- target link failed while linking "/tmp/foo_.o" "/tmp/foo.o"
```
With this suggestion:
```
jfelice@crunch /tmp
$ gsc -verbose -exe foo.scm
Parsing:
  "expr"
  "expr"

Compiling:

Dumping:
  #<primitive foo#>

Compilation finished.
/nix/store/1kn7fi3hhi33jms3113riyzwyn2yqpqd-gcc-wrapper-9.2.0/bin/gcc  -Os    -Wno-unused -Wno-write-strings -Wdisabled-optimization -fwrapv -fno-strict-aliasing -fno-trapping-math -fno-math-errno -fschedule-insns2 -fmodulo-sched -freschedule-modulo-scheduled-loops -fomit-frame-pointer -fPIC -fno-common -mpc64   -D___SINGLE_HOST  -I"/nix/store/9h6nzjy120q0ls0srfb6fr4iw26b6afm-gambit-4.9.3/include" -c -o "foo.o"  foo.c
/nix/store/1kn7fi3hhi33jms3113riyzwyn2yqpqd-gcc-wrapper-9.2.0/bin/gcc  -Os    -Wno-unused -Wno-write-strings -Wdisabled-optimization -fwrapv -fno-strict-aliasing -fno-trapping-math -fno-math-errno -fschedule-insns2 -fmodulo-sched -freschedule-modulo-scheduled-loops -fomit-frame-pointer -fPIC -fno-common -mpc64   -D___SINGLE_HOST  -I"/nix/store/9h6nzjy120q0ls0srfb6fr4iw26b6afm-gambit-4.9.3/include" -c -o "foo_.o"  foo_.c
/nix/store/1kn7fi3hhi33jms3113riyzwyn2yqpqd-gcc-wrapper-9.2.0/bin/gcc     -Wno-unused -Wno-write-strings -Wdisabled-optimization -fwrapv -fno-strict-aliasing -fno-trapping-math -fno-math-errno -fschedule-insns2 -fmodulo-sched -freschedule-modulo-scheduled-loops -fomit-frame-pointer -fPIC -fno-common -mpc64   -rdynamic  -D___SINGLE_HOST  -I"/nix/store/9h6nzjy120q0ls0srfb6fr4iw26b6afm-gambit-4.9.3/include"  -o "foo"   foo_.o foo.o "/nix/store/9h6nzjy120q0ls0srfb6fr4iw26b6afm-gambit-4.9.3/lib/libgambit.so" -lutil -ldl -lm  -L/nix/store/i8l8gcnz3jya1dr4205gbb92akay3f1f-openssl-1.1.1d/lib -lssl -lcrypto

jfelice@crunch /tmp
$ ./foo
hello, world

```
(it tries to find the libs in the bin package)
