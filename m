From: "manpages" <manpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [HaskellNG] Missing glib >=0.13.0.0 && <0.14
Date: Tue, 20 Jan 2015 09:40:06 +0000
Message-ID: <5863.c70627586@nixpkgs.nixlore.dev>
In-Reply-To: <5863@nixpkgs.nixlore.dev>
References: <5863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5863#issuecomment-70627586
X-GitHub-Login: manpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case,
```
gio' = doJailbreak pkgs.haskellngPackages.gio;
haskellEnvDemo = pkgs.haskellngPackages.ghcWithPackages (p: with p; [
  gio'
]);
```
Results in
```
replacing old ‘ghc-7.8.4’
installing ‘ghc-7.8.4’
download-from-binary-cache.pl: binary cache ‘http://hydra.cryp.to’ is not trusted (please add it to ‘trusted-binary-caches’ in /etc/nix/nix.conf)
these derivations will be built:
  /nix/store/0qh4jfkfyn8cn0rc9c0r715pbmqc6f1g-haskell-language-c-0.4.7.drv
  /nix/store/zayh0gkdxv6gbmblfzz3dnck469rf5y4-haskell-newtype-0.2.drv
  /nix/store/np0gkq4ypn4f060d513p78p6bdzp0hk8-haskell-constraints-0.4.1.3.drv
  /nix/store/z74xdy8rr901mhpn8y32mn12sqr15xc7-haskell-lifted-async-0.6.0.1.drv
  /nix/store/di75nskpdyfg3s9flvl27qmbqwjmrh54-haskell-shelly-1.6.0.drv
  /nix/store/4paji8w16n8bszj00x48c9gc5yzjm07f-c2hs-0.21.1.drv
  /nix/store/bxz380wr6v8g02nl18n620hirf7ss3sh-haskell-ncurses-0.2.11.drv
  /nix/store/wrf8sll3z1jvphfp1z7ij9ayp0gywjpi-haskell-gio-0.13.0.4.drv
  /nix/store/2vmcyrb4blh5l7j6qr15c2xhnl4d32v0-ghc-7.8.4.drv
building path(s) ‘/nix/store/ayq1h7zcvyd7p5bjpc7qy2wz3j5qlnrn-haskell-gio-0.13.0.4’
building path(s) ‘/nix/store/8yxbf9mai1q945y8wyws208n353wx536-haskell-language-c-0.4.7’
building path(s) ‘/nix/store/sxvhi3f57c6sf5w34w1qzdm6p2s0hbvv-haskell-newtype-0.2’
building /nix/store/8yxbf9mai1q945y8wyws208n353wx536-haskell-language-c-0.4.7
setupCompilerEnvironmentPhase
Building with /nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4.
building /nix/store/sxvhi3f57c6sf5w34w1qzdm6p2s0hbvv-haskell-newtype-0.2
setupCompilerEnvironmentPhase
Building with /nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4.
building /nix/store/ayq1h7zcvyd7p5bjpc7qy2wz3j5qlnrn-haskell-gio-0.13.0.4
setupCompilerEnvironmentPhase
Building with /nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4.
unpacking sources
unpacking source archive /nix/store/5gdd3i336kazi25mhmr435xk7d123j16-language-c-0.4.7.tar.gz
source root is language-c-0.4.7
patching sources
jailbreakPhase
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-haskell-language-c-0.4.7.drv-0/package.conf.d -j1
unpacking sources
unpacking source archive /nix/store/xpsfyhva3g4gk288xn7z4n9kjr41w3sg-newtype-0.2.tar.gz
unpacking sources
source root is newtype-0.2
unpacking source archive /nix/store/rm6jrh3nhdra3z9i2anc3frqiiq7kn2k-gio-0.13.0.4.tar.gz
patching sources
jailbreakPhase
source root is gio-0.13.0.4
compileBuildDriverPhase
patching sources
setupCompileFlags: -package-db=/tmp/nix-build-haskell-newtype-0.2.drv-0/package.conf.d -j1
jailbreakPhase
Running jailbreak-cabal to lift version restrictions on build inputs.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-haskell-gio-0.13.0.4.drv-0/package.conf.d -j1
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-haskell-language-c-0.4.7.drv-0/Main.o )
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-haskell-newtype-0.2.drv-0/Main.o )
[1 of 2] Compiling SetupWrapper     ( SetupWrapper.hs, /tmp/nix-build-haskell-gio-0.13.0.4.drv-0/SetupWrapper.o )
Linking Setup ...
Linking Setup ...
[2 of 2] Compiling Main             ( Setup.hs, /tmp/nix-build-haskell-gio-0.13.0.4.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/ayq1h7zcvyd7p5bjpc7qy2wz3j5qlnrn-haskell-gio-0.13.0.4 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=cc --package-db=/tmp/nix-build-haskell-gio-0.13.0.4.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/ayq1h7zcvyd7p5bjpc7qy2wz3j5qlnrn-haskell-gio-0.13.0.4/lib/ghc-7.8.4/gio-0.13.0.4 --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests --extra-include-dirs=/nix/store/5b38bh8arsmn8dxyk0cxl8fy73wyq6sb-glib-2.42.1/include --extra-lib-dirs=/nix/store/5b38bh8arsmn8dxyk0cxl8fy73wyq6sb-glib-2.42.1/lib --extra-include-dirs=/nix/store/1wckfzjh15azhw5bxrbrsbzrjklmsr82-pcre-8.36/include --extra-lib-dirs=/nix/store/1wckfzjh15azhw5bxrbrsbzrjklmsr82-pcre-8.36/lib --extra-include-dirs=/nix/store/a2p5i9hb5hpqssh7vp402r6n9slfayqx-zlib-1.2.8/include --extra-lib-dirs=/nix/store/a2p5i9hb5hpqssh7vp402r6n9slfayqx-zlib-1.2.8/lib --extra-include-dirs=/nix/store/ryh3xlyylb59awppkpd1q9kzbpb8d870-libffi-3.0.13/include --extra-lib-dirs=/nix/store/ryh3xlyylb59awppkpd1q9kzbpb8d870-libffi-3.0.13/lib --extra-lib-dirs=/nix/store/ryh3xlyylb59awppkpd1q9kzbpb8d870-libffi-3.0.13/lib64
configuring
configureFlags: --verbose --prefix=/nix/store/8yxbf9mai1q945y8wyws208n353wx536-haskell-language-c-0.4.7 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=cc --package-db=/tmp/nix-build-haskell-language-c-0.4.7.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/8yxbf9mai1q945y8wyws208n353wx536-haskell-language-c-0.4.7/lib/ghc-7.8.4/language-c-0.4.7 --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
configuring
configureFlags: --verbose --prefix=/nix/store/sxvhi3f57c6sf5w34w1qzdm6p2s0hbvv-haskell-newtype-0.2 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=cc --package-db=/tmp/nix-build-haskell-newtype-0.2.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/sxvhi3f57c6sf5w34w1qzdm6p2s0hbvv-haskell-newtype-0.2/lib/ghc-7.8.4/newtype-0.2 --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
[1 of 2] Compiling Gtk2HsSetup      ( Gtk2HsSetup.hs, dist/setup-wrapper/Gtk2HsSetup.o )
Configuring newtype-0.2...
Dependency base >=3.0 && <6: using base-4.7.0.2
Configuring language-c-0.4.7...
Flags chosen: separatesyb=True, usebytestrings=True, splitbase=True
Dependency array -any: using array-0.5.0.0
Dependency base ==4.*: using base-4.7.0.2
Dependency bytestring >=0.9.0: using bytestring-0.10.4.0
Dependency containers -any: using containers-0.5.5.1
Dependency directory -any: using directory-1.2.1.0
Dependency filepath -any: using filepath-1.3.0.2
Dependency pretty -any: using pretty-1.1.1.1
Dependency process -any: using process-1.2.0.0
Dependency syb -any: using syb-0.4.4
[2 of 2] Compiling Main             ( SetupMain.hs, dist/setup-wrapper/Main.o )
Linking dist/setup-wrapper/setup ...
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/ghc --info
Using Cabal-1.18.1.5 compiled by ghc-7.8
Using compiler: ghc-7.8.4
Using install prefix:
/nix/store/sxvhi3f57c6sf5w34w1qzdm6p2s0hbvv-haskell-newtype-0.2
Binaries installed in:
/nix/store/sxvhi3f57c6sf5w34w1qzdm6p2s0hbvv-haskell-newtype-0.2/bin
Libraries installed in:
/nix/store/sxvhi3f57c6sf5w34w1qzdm6p2s0hbvv-haskell-newtype-0.2/lib/ghc-7.8.4/newtype-0.2
Private binaries installed in:
/nix/store/sxvhi3f57c6sf5w34w1qzdm6p2s0hbvv-haskell-newtype-0.2/libexec
Data files installed in:
/nix/store/sxvhi3f57c6sf5w34w1qzdm6p2s0hbvv-haskell-newtype-0.2/share/x86_64-linux-ghc-7.8.4/newtype-0.2
Documentation installed in:
/nix/store/sxvhi3f57c6sf5w34w1qzdm6p2s0hbvv-haskell-newtype-0.2/share/doc/x86_64-linux-ghc-7.8.4/newtype-0.2
Configuration files installed in:
/nix/store/sxvhi3f57c6sf5w34w1qzdm6p2s0hbvv-haskell-newtype-0.2/etc
No alex found
Using ar found on system at:
/nix/store/wr5c9d4mjb4c7gqvpv2qzg2z4h4lry17-binutils-2.23.1/bin/ar
No c2hs found
No cpphs found
No ffihugs found
Using gcc version 4.8.4 given by user at:
/nix/store/ng41cx2qbqmr81b4cvxvm9qi80kbasv0-gcc-wrapper-4.8.4/bin/cc
Using ghc version 7.8.4 found on system at:
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/ghc
Using ghc-pkg version 7.8.4 found on system at:
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/ghc-pkg
No greencard found
Using haddock version 2.14.3 found on system at:
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/haddock
No happy found
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/hpc
Using hsc2hs version 0.67 found on system at:
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/hsc2hs
Using hscolour version 1.20 found on system at:
/nix/store/1x496nh8iyy1264vczbqjfawhq4glv29-hscolour-1.20.3/bin/HsColour
No hugs found
No jhc found
Using ld found on system at:
/nix/store/ng41cx2qbqmr81b4cvxvm9qi80kbasv0-gcc-wrapper-4.8.4/bin/ld
No lhc found
No lhc-pkg found
No nhc98 found
No pkg-config found
Using ranlib found on system at:
/nix/store/wr5c9d4mjb4c7gqvpv2qzg2z4h4lry17-binutils-2.23.1/bin/ranlib
Using strip found on system at:
/nix/store/wr5c9d4mjb4c7gqvpv2qzg2z4h4lry17-binutils-2.23.1/bin/strip
Using tar found on system at:
/nix/store/k9ama576yfrfx1837rg4rrilma8pnwks-gnutar-1.27.1/bin/tar
No uhc found
building
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/ghc --info
Using Cabal-1.18.1.5 compiled by ghc-7.8
Using compiler: ghc-7.8.4
Using install prefix:
/nix/store/8yxbf9mai1q945y8wyws208n353wx536-haskell-language-c-0.4.7
Binaries installed in:
/nix/store/8yxbf9mai1q945y8wyws208n353wx536-haskell-language-c-0.4.7/bin
Libraries installed in:
/nix/store/8yxbf9mai1q945y8wyws208n353wx536-haskell-language-c-0.4.7/lib/ghc-7.8.4/language-c-0.4.7
Private binaries installed in:
/nix/store/8yxbf9mai1q945y8wyws208n353wx536-haskell-language-c-0.4.7/libexec
Data files installed in:
/nix/store/8yxbf9mai1q945y8wyws208n353wx536-haskell-language-c-0.4.7/share/x86_64-linux-ghc-7.8.4/language-c-0.4.7
Documentation installed in:
/nix/store/8yxbf9mai1q945y8wyws208n353wx536-haskell-language-c-0.4.7/share/doc/x86_64-linux-ghc-7.8.4/language-c-0.4.7
Configuration files installed in:
/nix/store/8yxbf9mai1q945y8wyws208n353wx536-haskell-language-c-0.4.7/etc
Using alex version 3.1.4 found on system at:
/nix/store/4ks4ncx8pqlm8d94vcsq6xgb8rc7gvx9-alex-3.1.4/bin/alex
Using ar found on system at:
/nix/store/wr5c9d4mjb4c7gqvpv2qzg2z4h4lry17-binutils-2.23.1/bin/ar
No c2hs found
No cpphs found
No ffihugs found
Using gcc version 4.8.4 given by user at:
/nix/store/ng41cx2qbqmr81b4cvxvm9qi80kbasv0-gcc-wrapper-4.8.4/bin/cc
Using ghc version 7.8.4 found on system at:
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/ghc
Using ghc-pkg version 7.8.4 found on system at:
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/ghc-pkg
No greencard found
Using haddock version 2.14.3 found on system at:
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/haddock
Using happy version 1.19.5 found on system at:
/nix/store/gppfm8wagd5xy4k5fsb7mkr1zcxi11qw-happy-1.19.5/bin/happy
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/hpc
Using hsc2hs version 0.67 found on system at:
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/hsc2hs
Using hscolour version 1.20 found on system at:
/nix/store/1x496nh8iyy1264vczbqjfawhq4glv29-hscolour-1.20.3/bin/HsColour
No hugs found
No jhc found
Using ld found on system at:
/nix/store/ng41cx2qbqmr81b4cvxvm9qi80kbasv0-gcc-wrapper-4.8.4/bin/ld
No lhc found
No lhc-pkg found
No nhc98 found
No pkg-config found
Using ranlib found on system at:
/nix/store/wr5c9d4mjb4c7gqvpv2qzg2z4h4lry17-binutils-2.23.1/bin/ranlib
Using strip found on system at:
/nix/store/wr5c9d4mjb4c7gqvpv2qzg2z4h4lry17-binutils-2.23.1/bin/strip
Using tar found on system at:
/nix/store/k9ama576yfrfx1837rg4rrilma8pnwks-gnutar-1.27.1/bin/tar
No uhc found
building
Building newtype-0.2...
Preprocessing library newtype-0.2...
Building language-c-0.4.7...
Preprocessing library language-c-0.4.7...
[1 of 1] Compiling Control.Newtype  ( Control/Newtype.hs, dist/build/Control/Newtype.o )
In-place registering newtype-0.2...
haddockPhase
Running Haddock for newtype-0.2...
Running hscolour for newtype-0.2...
Preprocessing library newtype-0.2...
Preprocessing library newtype-0.2...
Configuring gio-0.13.0.4...
setup: At least the following dependencies are missing:
glib -any
builder for ‘/nix/store/wrf8sll3z1jvphfp1z7ij9ayp0gywjpi-haskell-gio-0.13.0.4.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/2vmcyrb4blh5l7j6qr15c2xhnl4d32v0-ghc-7.8.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/2vmcyrb4blh5l7j6qr15c2xhnl4d32v0-ghc-7.8.4.drv’ failed
```
