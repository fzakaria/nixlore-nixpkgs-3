From: "rwese" <rwese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use avr-gcc
Date: Wed, 10 Jul 2024 09:47:43 +0000
Message-ID: <48205.c2220046874@nixpkgs.nixlore.dev>
In-Reply-To: <48205@nixpkgs.nixlore.dev>
References: <48205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48205#issuecomment-2220046874
X-GitHub-Login: rwese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happening:

```
$ nix-shell --pure -p pkgsCross.avr.buildPackages.gcc --run 'avr-gcc'
avr-gcc: error: unrecognized command-line option '-iframework'
```

my setup:

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

version:

```
 nix-shell --pure -p pkgsCross.avr.buildPackages.gcc --run 'avr-gcc -v'
Using built-in specs.
Reading specs from /nix/store/6kipcsjy6ypm8xl1h2sp0b2s8pwssfcc-avr-gcc-13.2.0/lib/gcc/avr/13.2.0/device-specs/specs-avr2
COLLECT_GCC=/nix/store/6kipcsjy6ypm8xl1h2sp0b2s8pwssfcc-avr-gcc-13.2.0/bin/avr-gcc
COLLECT_LTO_WRAPPER=/nix/store/6kipcsjy6ypm8xl1h2sp0b2s8pwssfcc-avr-gcc-13.2.0/libexec/gcc/avr/13.2.0/lto-wrapper
Target: avr
Configured with: ../gcc-13.2.0/configure --prefix=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-avr-gcc-13.2.0 --with-gmp-include=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gmp-with-cxx-6.3.0-dev/include --with-gmp-lib=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gmp-with-cxx-6.3.0/lib --with-mpfr-include=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpfr-4.2.1-dev/include --with-mpfr-lib=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpfr-4.2.1/lib --with-mpc=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libmpc-1.3.1 --with-native-system-header-dir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-avr-libc-avr-2.1.0/avr/include --with-build-sysroot=/ --with-gxx-include-dir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-avr-gcc-13.2.0/include/c++/13.2.0/ --program-prefix=avr- --enable-lto --disable-libstdcxx-pch --without-included-gettext --with-system-zlib --enable-static --enable-languages=c,c++ --enable-multilib --disable-libquadmath --disable-shared --enable-plugin --disable-libcc1 --with-as=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-avr-binutils-wrapper-2.41/bin/avr-as --with-ld=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-avr-binutils-wrapper-2.41/bin/avr-ld --with-headers=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-avr-libc-avr-2.1.0/avr/include --enable-__cxa_atexit --enable-long-long --enable-threads=single --enable-nls --with-avrlibc --build=aarch64-apple-darwin --host=aarch64-apple-darwin --target=avr
Thread model: single
Supported LTO compression algorithms: zlib
```
