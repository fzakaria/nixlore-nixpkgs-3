From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross-compiling haskell executables for Android
Date: Wed, 27 Feb 2019 22:47:01 +0000
Message-ID: <56493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56493
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I was under the impression that cross-compiling Haskell executables for Android *should* work (if that is wrong and it actually never worked, then sorry for the noise). An example for a most simple program is `hello`.

### Steps to reproduce

Unfortunately, it does not:
```
~/build/nixpkgs $ git log  --oneline -n 1
e416d2f8b9a (HEAD -> staging, origin/staging) Merge pull request #55650 from dtzWill/update/plasma-5-5.15.0
~/build/nixpkgs $ nix-build -A pkgsCross.aarch64-android-prebuilt.haskellPackages.hello
these derivations will be built:
  /nix/store/0w5gdsxj03sz68davdx2an1qlxzi6mj0-gmp-6.1.2-aarch64-unknown-linux-android.drv
  /nix/store/3lvmr6di73ryppv6ih7hdrzcrkk98nzx-libiconv-1.15-aarch64-unknown-linux-android.drv
  /nix/store/6y8ikfq1c04fs3cx9ps9xj42mkvn3cpd-libffi-3.2.1-aarch64-unknown-linux-android.drv
  /nix/store/l9pvmi893m49yb5yd22vy6wsl5qk8vpx-aarch64-unknown-linux-android-ghc-8.6.3.drv
  /nix/store/8zqay0rqn17xsnwbng1cghsraz3p23zc-hello-1.0.0.2-aarch64-unknown-linux-android.drv
building '/nix/store/0w5gdsxj03sz68davdx2an1qlxzi6mj0-gmp-6.1.2-aarch64-unknown-linux-android.drv'...
unpacking sources
unpacking source archive /nix/store/8lz4k7gnsj4mj44y7vwcrhxw92m00xwp-gmp-6.1.2.tar.bz2
source root is gmp-6.1.2
setting SOURCE_DATE_EPOCH to timestamp 1481903147 of file gmp-6.1.2/mini-gmp/tests/testutils.h
patching sources
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
configuring
fixing libtool script ./ltmain.sh
configure flags: --disable-static --prefix=/nix/store/hsj86fcih1m95rmkvrkrkkkis7p7hc7a-gmp-6.1.2-aarch64-unknown-linux-android --bindir=/nix/store/hsj86fcih1m95rmkvrkrkkkis7p7hc7a-gmp-6.1.2-aarch64-unknown-linux-android/bin --sbindir=/nix/store/hsj86fcih1m95rmkvrkrkkkis7p7hc7a-gmp-6.1.2-aarch64-unknown-linux-android/sbin --includedir=/nix/store/n30rs13m9nbfy895qq58sii3c9vn04yf-gmp-6.1.2-aarch64-unknown-linux-android-dev/include --oldincludedir=/nix/store/n30rs13m9nbfy895qq58sii3c9vn04yf-gmp-6.1.2-aarch64-unknown-linux-android-dev/include --mandir=/nix/store/hsj86fcih1m95rmkvrkrkkkis7p7hc7a-gmp-6.1.2-aarch64-unknown-linux-android/share/man --infodir=/nix/store/q7d3hfbdkdvw7pm2yjhwq9ln4sr42jp6-gmp-6.1.2-aarch64-unknown-linux-android-info/share/info --docdir=/nix/store/hsj86fcih1m95rmkvrkrkkkis7p7hc7a-gmp-6.1.2-aarch64-unknown-linux-android/share/doc/gmp --libdir=/nix/store/hsj86fcih1m95rmkvrkrkkkis7p7hc7a-gmp-6.1.2-aarch64-unknown-linux-android/lib --libexecdir=/nix/store/hsj86fcih1m95rmkvrkrkkkis7p7hc7a-gmp-6.1.2-aarch64-unknown-linux-android/libexec --localedir=/nix/store/hsj86fcih1m95rmkvrkrkkkis7p7hc7a-gmp-6.1.2-aarch64-unknown-linux-android/share/locale --with-pic --disable-cxx --disable-fat --build=x86_64-unknown-linux-gnu --disable-assembly --build=x86_64-unknown-linux-gnu --host=aarch64-unknown-linux-android
checking build system type... x86_64-unknown-linux-gnu
checking host system type... aarch64-unknown-linux-android
checking for a BSD-compatible install... /nix/store/d9s1kq1bnwqgxwcvv4zrc36ysnxg8gv7-coreutils-8.30/bin/install -c
checking whether build environment is sane... yes
checking for aarch64-unknown-linux-android-strip... aarch64-unknown-linux-android-strip
checking for a thread-safe mkdir -p... /nix/store/d9s1kq1bnwqgxwcvv4zrc36ysnxg8gv7-coreutils-8.30/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking ABI=64
checking whether aarch64-unknown-linux-android-gcc is gcc... yes
checking compiler aarch64-unknown-linux-android-gcc -O2 -pedantic ... no
checking ABI=32
checking whether aarch64-unknown-linux-android-gcc is gcc... yes
checking compiler aarch64-unknown-linux-android-gcc -O2 -pedantic -fomit-frame-pointer ... no
configure: error: could not find a working compiler, see config.log for details
builder for '/nix/store/0w5gdsxj03sz68davdx2an1qlxzi6mj0-gmp-6.1.2-aarch64-unknown-linux-android.drv' failed with exit code 1
cannot build derivation '/nix/store/l9pvmi893m49yb5yd22vy6wsl5qk8vpx-aarch64-unknown-linux-android-ghc-8.6.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8zqay0rqn17xsnwbng1cghsraz3p23zc-hello-1.0.0.2-aarch64-unknown-linux-android.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8zqay0rqn17xsnwbng1cghsraz3p23zc-hello-1.0.0.2-aarch64-unknown-linux-android.drv' failed
```

This is `staging` with the Android-related fixes from https://github.com/NixOS/nixpkgs/pull/56197 (thanks for them!) already present.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0-2-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
find: '/nix/var/nix/profiles/per-user': No such file or directory
```

I am opening this issues for “simple Haskell programs”, as a blocker for the more ambitious issues about OpenGl (#56121) and SDL (#56120).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56493
