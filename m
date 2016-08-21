From: "michaelmesser" <michaelmesser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing stack fails on OS X
Date: Sun, 21 Aug 2016 14:50:39 +0000
Message-ID: <17892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17892
X-GitHub-Login: michaelmesser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installing stack fails on OS X
### Steps to reproduce
```
$ nix-env -i stack
installing ‘stack-1.1.2’
these derivations will be built:
  /nix/store/rj1xhnfy1wsynq7d9c9pjsyl6b6r39n7-libsecurity_utilities-osx-10.7.5.drv
  /nix/store/sqffqmb0j1biyx8kiz15hl1l7izlljix-libsecurity_cdsa_utilities-osx-10.7.5.drv
  /nix/store/lgd9272chx5kdsy6vm9jiw61442hs01a-libsecurity_cdsa_plugin-osx-10.7.5.drv
  /nix/store/wc96ns5mrxrplw8487mmv4wkarascy6z-libsecurityd-osx-10.7.5.drv
  /nix/store/v9ax9972sw4limxjsmgxd7qrrfna9qk2-libsecurity_cdsa_client-osx-10.7.5.drv
  /nix/store/0af5a3jfxlvxivcf15x1sbj1jrfpw6gl-libsecurity_sd_cspdl-osx-10.7.5.drv
  /nix/store/f2qsv28ss0h49hw66xjgsbii1k6a0zrw-libsecurity_cdsa_utils-osx-10.7.5.drv
  /nix/store/jh3m02fp3nwkj8xgm1a18j52yrmlr4r6-libsecurity_asn1-osx-10.7.5.drv
  /nix/store/441dlh3xmm3hvx7rqsr0lfgphb45hzyy-libsecurity_apple_csp-osx-10.7.5.drv
  /nix/store/485vycx03sjr0g46c4aqr76zh760hrh2-libsecurity_pkcs12-osx-10.7.5.drv
  /nix/store/1afzq0j0fn02g53mxlch8djjj6xc92zv-security_dotmac_tp-osx-10.9.5.drv
  /nix/store/9i8p5g9pgdb1nrpbk7g2vwcj0yjp02d5-libsecurity_ocspd-osx-10.7.5.drv
  /nix/store/9x3crw6kgfld8qvzz4b8yb74sncfmqr9-libsecurity_keychain-osx-10.7.5.drv
  /nix/store/dmw07ykrzwgsinmz473jr8xykqkmaiaj-libsecurity_filedb-osx-10.7.5.drv
  /nix/store/cn0h6x17ih5rm5ya24slhm1fcbidn61h-libsecurity_mds-osx-10.7.5.drv
  /nix/store/f92qkscsnryhz7a8km0x01y7ypj9mrg8-libsecurity_cssm-osx-10.7.5.drv
  /nix/store/rdvrrlan1cbnfna06bjx2x4kv1i57v0y-libsecurity_apple_file_dl-osx-10.7.5.drv
  /nix/store/w7x3g06n32g7l5p101f0x8r75mw7k5qb-libsecurity_apple_x509_tp-osx-10.7.5.drv
  /nix/store/xgigi5ib3kq20kmizfj01k2vnqqymgcv-libsecurity_apple_x509_cl-osx-10.7.5.drv
  /nix/store/z466slsc0rnpxvmaawlk02g57l7xacbm-libsecurity_apple_cspdl-osx-10.7.5.drv
  /nix/store/xlsfxmc7m1l8hsdld6m4lm7gq9m0cf1z-SecurityTool-55115.drv
  /nix/store/01915hfspjvlrn51apz07b0miqxswv5s-x509-system-1.6.3.drv
  /nix/store/ms2jfj5ci8vqa084ml94363ivqfaml8i-connection-0.2.5.drv
  /nix/store/hgfzxzcaj3ghnfkck7gfvrabl2a6gzqd-http-client-tls-0.2.4.1.drv
  /nix/store/1vzdggxlx32232j652m5lmfkhw1bffym-http-conduit-2.1.11.drv
  /nix/store/kbxym3c8l573zc6qi8yd5l5ss7c8rpm8-Glob-0.7.10.drv
  /nix/store/88rpjcfyzbmkfpl10qs97kzha1cc7v9d-hpack-0.14.1.drv
  /nix/store/mzsp9bdkzlnnpl7i8mbqfc1cwa5rzxwm-stack-1.1.2.drv
building path(s) ‘/nix/store/5hw7cnwydyh3v89f46dakg8i2d4qbajp-Glob-0.7.10’
setupCompilerEnvironmentPhase
Build with /nix/store/8hrfqmhfbh87aw6qbwv72yajwkrln0rs-ghc-8.0.1.
unpacking sources
unpacking source archive /nix/store/xfgybqri93gm1gm9jbgln8a24syvgw45-Glob-0.7.10.tar.gz
source root is Glob-0.7.10
setting SOURCE_DATE_EPOCH to timestamp 1468861139 of file Glob-0.7.10/tests/Utils.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/private/var/folders/_m/1h8dd_fd3dx3qvtq87_c4q480000gn/T/nix-build-Glob-0.7.10.drv-0/package.conf.d -j8 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /private/var/folders/_m/1h8dd_fd3dx3qvtq87_c4q480000gn/T/nix-build-Glob-0.7.10.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/5hw7cnwydyh3v89f46dakg8i2d4qbajp-Glob-0.7.10 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=clang --package-db=/private/var/folders/_m/1h8dd_fd3dx3qvtq87_c4q480000gn/T/nix-build-Glob-0.7.10.drv-0/package.conf.d --ghc-option=-optl=-Wl,-headerpad_max_install_names --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring Glob-0.7.10...
Dependency HUnit >=1.2 && <1.4: using HUnit-1.3.1.1
Dependency QuickCheck ==2.*: using QuickCheck-2.8.2
Dependency base ==4.*: using base-4.9.0.0
Dependency containers <0.6: using containers-0.5.7.1
Dependency directory <1.3: using directory-1.2.6.2
Dependency dlist >=0.4 && <0.9: using dlist-0.8.0.1
Dependency filepath >=1.1 && <1.5: using filepath-1.4.1.0
Dependency test-framework >=0.2 && <1: using test-framework-0.8.1.1
Dependency test-framework-hunit >=0.2 && <1: using
test-framework-hunit-0.3.0.2
Dependency test-framework-quickcheck2 >=0.3 && <1: using
test-framework-quickcheck2-0.3.0.3
Dependency transformers >=0.2 && <0.6: using transformers-0.5.2.0
Dependency transformers-compat >=0.3 && <0.6: using
transformers-compat-0.5.1.4
Using Cabal-1.24.0.0 compiled by ghc-8.0
Using compiler: ghc-8.0.1
Using install prefix: /nix/store/5hw7cnwydyh3v89f46dakg8i2d4qbajp-Glob-0.7.10
Binaries installed in:
/nix/store/5hw7cnwydyh3v89f46dakg8i2d4qbajp-Glob-0.7.10/bin
Libraries installed in:
/nix/store/5hw7cnwydyh3v89f46dakg8i2d4qbajp-Glob-0.7.10/lib/ghc-8.0.1/Glob-0.7.10
Private binaries installed in:
/nix/store/5hw7cnwydyh3v89f46dakg8i2d4qbajp-Glob-0.7.10/libexec
Data files installed in:
/nix/store/5hw7cnwydyh3v89f46dakg8i2d4qbajp-Glob-0.7.10/share/x86_64-osx-ghc-8.0.1/Glob-0.7.10
Documentation installed in:
/nix/store/5hw7cnwydyh3v89f46dakg8i2d4qbajp-Glob-0.7.10/share/doc/x86_64-osx-ghc-8.0.1/Glob-0.7.10
Configuration files installed in:
/nix/store/5hw7cnwydyh3v89f46dakg8i2d4qbajp-Glob-0.7.10/etc
No alex found
Using ar found on system at:
/nix/store/m3fsfc4q13d8mahlix7v2fifmnbqx7lh-cctools-binutils-darwin/bin/ar
No c2hs found
No cpphs found
Using gcc version 4.2.1 given by user at:
/nix/store/x1ggsi9mfah810sgga461ylisxp7xmcq-clang-wrapper-3.7.1/bin/clang
Using ghc version 8.0.1 found on system at:
/nix/store/8hrfqmhfbh87aw6qbwv72yajwkrln0rs-ghc-8.0.1/bin/ghc
Using ghc-pkg version 8.0.1 found on system at:
/nix/store/8hrfqmhfbh87aw6qbwv72yajwkrln0rs-ghc-8.0.1/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.17.2 found on system at:
/nix/store/8hrfqmhfbh87aw6qbwv72yajwkrln0rs-ghc-8.0.1/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/8hrfqmhfbh87aw6qbwv72yajwkrln0rs-ghc-8.0.1/bin/hpc
Using hsc2hs version 0.68 found on system at:
/nix/store/8hrfqmhfbh87aw6qbwv72yajwkrln0rs-ghc-8.0.1/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/1s5zx8x9ahygdsiiws3x3j3vcnrm9fhb-hscolour-1.24.1/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/x1ggsi9mfah810sgga461ylisxp7xmcq-clang-wrapper-3.7.1/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using strip found on system at:
/nix/store/m3fsfc4q13d8mahlix7v2fifmnbqx7lh-cctools-binutils-darwin/bin/strip
Using tar found on system at:
/nix/store/6zblhyadmq2s1nqf0pzplr8ld41mhbk6-gnutar-1.29/bin/tar
No uhc found
building
Building Glob-0.7.10...
Preprocessing library Glob-0.7.10...
[1 of 7] Compiling System.FilePath.Glob.Utils ( System/FilePath/Glob/Utils.hs, dist/build/System/FilePath/Glob/Utils.o )
[2 of 7] Compiling System.FilePath.Glob.Base ( System/FilePath/Glob/Base.hs, dist/build/System/FilePath/Glob/Base.o )
[3 of 7] Compiling System.FilePath.Glob.Match ( System/FilePath/Glob/Match.hs, dist/build/System/FilePath/Glob/Match.o )
[4 of 7] Compiling System.FilePath.Glob.Directory ( System/FilePath/Glob/Directory.hs, dist/build/System/FilePath/Glob/Directory.o )
[5 of 7] Compiling System.FilePath.Glob.Simplify ( System/FilePath/Glob/Simplify.hs, dist/build/System/FilePath/Glob/Simplify.o )
[6 of 7] Compiling System.FilePath.Glob.Primitive ( System/FilePath/Glob/Primitive.hs, dist/build/System/FilePath/Glob/Primitive.o )
[7 of 7] Compiling System.FilePath.Glob ( System/FilePath/Glob.hs, dist/build/System/FilePath/Glob.o )
Preprocessing test suite 'glob-tests' for Glob-0.7.10...

Tests/Utils.hs:3:8: error:
    File name does not match module name:
    Saw: ‘Utils’
    Expected: ‘Tests.Utils’
builder for ‘/nix/store/kbxym3c8l573zc6qi8yd5l5ss7c8rpm8-Glob-0.7.10.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/88rpjcfyzbmkfpl10qs97kzha1cc7v9d-hpack-0.14.1.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/8kw26n60wrg4y18frgd3c4njda9yiv24-libsecurity_utilities-osx-10.7.5’
killing process 65089
cannot build derivation ‘/nix/store/mzsp9bdkzlnnpl7i8mbqfc1cwa5rzxwm-stack-1.1.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/mzsp9bdkzlnnpl7i8mbqfc1cwa5rzxwm-stack-1.1.2.drv’ failed
```
## Technical details
- System: OS X 10.11.6
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre88706.b8e215f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17892
