From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build haskellPackages.mighttpd2 on 16.09 (16.09.741.354fd37)
Date: Mon, 17 Oct 2016 05:38:48 +0000
Message-ID: <19611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19611
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cannot build/install `haskellPackages.mighttpd2`.
### Steps to reproduce

`nix-env -f '<nixpkgs>' -iA haskellPackages.mighttpd2` results in the following:
```
installing ‘mighttpd2-3.3.4’
these derivations will be built:
  /nix/store/b2z83cbxbwgsndgpklsd2f7lmpdhk925-wai-app-file-cgi-3.1.3.drv
  /nix/store/gxbr1gk4l3hsaxbp97x46x8bzj4mzsp6-mighttpd2-3.3.4.drv
building path(s) ‘/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3’
setupCompilerEnvironmentPhase
Build with /nix/store/njls663z633511jlz0pf79v98az32x2n-ghc-8.0.1.
unpacking sources
unpacking source archive /nix/store/gq5x7b40awfd3flifsip7l3hzjg6rs6c-wai-app-file-cgi-3.1.3.tar.gz
source root is wai-app-file-cgi-3.1.3
setting SOURCE_DATE_EPOCH to timestamp 1467950336 of file wai-app-file-cgi-3.1.3/wai-app-file-cgi.cabal
patching sources
Run jailbreak-cabal to lift version restrictions on build inputs.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-wai-app-file-cgi-3.1.3.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-wai-app-file-cgi-3.1.3.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-wai-app-file-cgi-3.1.3.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3/lib/ghc-8.0.1/wai-app-file-cgi-3.1.3 --enable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --disable-tests
Configuring wai-app-file-cgi-3.1.3...
Dependency array -any: using array-0.5.1.1
Dependency attoparsec -any: using attoparsec-0.13.1.0
Dependency attoparsec-conduit -any: using attoparsec-conduit-1.1.0
Dependency base -any: using base-4.9.0.0
Dependency blaze-builder -any: using blaze-builder-0.4.0.2
Dependency blaze-html -any: using blaze-html-0.8.1.2
Dependency bytestring -any: using bytestring-0.10.8.1
Dependency case-insensitive -any: using case-insensitive-1.2.0.7
Dependency conduit -any: using conduit-1.2.8
Dependency conduit-extra -any: using conduit-extra-1.1.13.3
Dependency containers -any: using containers-0.5.7.1
Dependency data-default-class -any: using data-default-class-0.1.2.0
Dependency directory -any: using directory-1.2.6.2
Dependency filepath -any: using filepath-1.4.1.0
Dependency http-client -any: using http-client-0.4.31.1
Dependency http-conduit -any: using http-conduit-2.1.11
Dependency http-date -any: using http-date-0.0.6.1
Dependency http-types -any: using http-types-0.9.1
Dependency io-choice -any: using io-choice-0.0.6
Dependency lifted-base -any: using lifted-base-0.2.3.8
Dependency mime-types -any: using mime-types-0.1.0.7
Dependency network -any: using network-2.6.3.1
Dependency process -any: using process-1.4.2.0
Dependency sockaddr -any: using sockaddr-0.0.0
Dependency static-hash -any: using static-hash-0.0.1
Dependency text -any: using text-1.2.2.1
Dependency transformers -any: using transformers-0.5.2.0
Dependency unix -any: using unix-2.7.2.0
Dependency wai -any: using wai-3.2.1.1
Dependency wai-conduit -any: using wai-conduit-3.0.0.3
Dependency warp -any: using warp-3.2.8
Dependency word8 -any: using word8-0.1.2
Using Cabal-1.24.0.0 compiled by ghc-8.0
Using compiler: ghc-8.0.1
Using install prefix:
/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3
Binaries installed in:
/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3/bin
Libraries installed in:
/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3/lib/ghc-8.0.1/wai-app-file-cgi-3.1.3
Private binaries installed in:
/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3/libexec
Data files installed in:
/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3/share/x86_64-linux-ghc-8.0.1/wai-app-file-cgi-3.1.3
Documentation installed in:
/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3/share/doc/x86_64-linux-ghc-8.0.1/wai-app-file-cgi-3.1.3
Configuration files installed in:
/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3/etc
No alex found    installing ‘mighttpd2-3.3.4’
these derivations will be built:
  /nix/store/b2z83cbxbwgsndgpklsd2f7lmpdhk925-wai-app-file-cgi-3.1.3.drv
  /nix/store/gxbr1gk4l3hsaxbp97x46x8bzj4mzsp6-mighttpd2-3.3.4.drv
building path(s) ‘/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3’
setupCompilerEnvironmentPhase
Build with /nix/store/njls663z633511jlz0pf79v98az32x2n-ghc-8.0.1.
unpacking sources
unpacking source archive /nix/store/gq5x7b40awfd3flifsip7l3hzjg6rs6c-wai-app-file-cgi-3.1.3.tar.gz
source root is wai-app-file-cgi-3.1.3
setting SOURCE_DATE_EPOCH to timestamp 1467950336 of file wai-app-file-cgi-3.1.3/wai-app-file-cgi.cabal
patching sources
Run jailbreak-cabal to lift version restrictions on build inputs.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-wai-app-file-cgi-3.1.3.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-wai-app-file-cgi-3.1.3.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-wai-app-file-cgi-3.1.3.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3/lib/ghc-8.0.1/wai-app-file-cgi-3.1.3 --enable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --disable-tests
Configuring wai-app-file-cgi-3.1.3...
Dependency array -any: using array-0.5.1.1
Dependency attoparsec -any: using attoparsec-0.13.1.0
Dependency attoparsec-conduit -any: using attoparsec-conduit-1.1.0
Dependency base -any: using base-4.9.0.0
Dependency blaze-builder -any: using blaze-builder-0.4.0.2
Dependency blaze-html -any: using blaze-html-0.8.1.2
Dependency bytestring -any: using bytestring-0.10.8.1
Dependency case-insensitive -any: using case-insensitive-1.2.0.7
Dependency conduit -any: using conduit-1.2.8
Dependency conduit-extra -any: using conduit-extra-1.1.13.3
Dependency containers -any: using containers-0.5.7.1
Dependency data-default-class -any: using data-default-class-0.1.2.0
Dependency directory -any: using directory-1.2.6.2
Dependency filepath -any: using filepath-1.4.1.0
Dependency http-client -any: using http-client-0.4.31.1
Dependency http-conduit -any: using http-conduit-2.1.11
Dependency http-date -any: using http-date-0.0.6.1
Dependency http-types -any: using http-types-0.9.1
Dependency io-choice -any: using io-choice-0.0.6
Dependency lifted-base -any: using lifted-base-0.2.3.8
Dependency mime-types -any: using mime-types-0.1.0.7
Dependency network -any: using network-2.6.3.1
Dependency process -any: using process-1.4.2.0
Dependency sockaddr -any: using sockaddr-0.0.0
Dependency static-hash -any: using static-hash-0.0.1
Dependency text -any: using text-1.2.2.1
Dependency transformers -any: using transformers-0.5.2.0
Dependency unix -any: using unix-2.7.2.0
Dependency wai -any: using wai-3.2.1.1
Dependency wai-conduit -any: using wai-conduit-3.0.0.3
Dependency warp -any: using warp-3.2.8
Dependency word8 -any: using word8-0.1.2
Using Cabal-1.24.0.0 compiled by ghc-8.0
Using compiler: ghc-8.0.1
Using install prefix:
/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3
Binaries installed in:
/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3/bin
Libraries installed in:
/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3/lib/ghc-8.0.1/wai-app-file-cgi-3.1.3
Private binaries installed in:
/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3/libexec
Data files installed in:
/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3/share/x86_64-linux-ghc-8.0.1/wai-app-file-cgi-3.1.3
Documentation installed in:
/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3/share/doc/x86_64-linux-ghc-8.0.1/wai-app-file-cgi-3.1.3
Configuration files installed in:
/nix/store/6q3b5cmvlpdn0vzs1p0v5gdw281q2ham-wai-app-file-cgi-3.1.3/etc
No alex found
Using ar found on system at:
/nix/store/nm9r5lymydnsrlxjn30ym2kix6mbyr19-binutils-2.27/bin/ar
No c2hs found
No cpphs found
Using gcc version 5.4.0 given by user at:
/nix/store/dp2nf60lqzy1kbhd78ndf5nm3fb3qicd-gcc-wrapper-5.4.0/bin/gcc
Using ghc version 8.0.1 found on system at:
/nix/store/njls663z633511jlz0pf79v98az32x2n-ghc-8.0.1/bin/ghc
Using ghc-pkg version 8.0.1 found on system at:
/nix/store/njls663z633511jlz0pf79v98az32x2n-ghc-8.0.1/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.17.2 found on system at:
/nix/store/njls663z633511jlz0pf79v98az32x2n-ghc-8.0.1/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/njls663z633511jlz0pf79v98az32x2n-ghc-8.0.1/bin/hpc
Using hsc2hs version 0.68 found on system at:
/nix/store/njls663z633511jlz0pf79v98az32x2n-ghc-8.0.1/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/i87sizgmy6p7gs455icp8nvqfiv5yldf-hscolour-1.24.1/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/dp2nf60lqzy1kbhd78ndf5nm3fb3qicd-gcc-wrapper-5.4.0/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using strip version 2.27 found on system at:
/nix/store/nm9r5lymydnsrlxjn30ym2kix6mbyr19-binutils-2.27/bin/strip
Using tar found on system at:
/nix/store/fs8qx9alnwxankf6jn09lraqan6diwf3-gnutar-1.29/bin/tar
No uhc found
building
Building wai-app-file-cgi-3.1.3...
Preprocessing library wai-app-file-cgi-3.1.3...
[ 1 of 15] Compiling Network.Wai.Application.Classic.Lang ( Network/Wai/Application/Classic/Lang.hs, dist/build/Network/Wai/Application/Classic/Lang.o )
[ 2 of 15] Compiling Network.Wai.Application.Classic.EventSource ( Network/Wai/Application/Classic/EventSource.hs, dist/build/Network/Wai/Application/Classic/EventSource.o )
[ 3 of 15] Compiling Network.Wai.Application.Classic.Conduit ( Network/Wai/Application/Classic/Conduit.hs, dist/build/Network/Wai/Application/Classic/Conduit.o )
[ 4 of 15] Compiling Network.Wai.Application.Classic.Header ( Network/Wai/Application/Classic/Header.hs, dist/build/Network/Wai/Application/Classic/Header.o )
[ 5 of 15] Compiling Network.Wai.Application.Classic.Path ( Network/Wai/Application/Classic/Path.hs, dist/build/Network/Wai/Application/Classic/Path.o )
[ 6 of 15] Compiling Network.Wai.Application.Classic.Types ( Network/Wai/Application/Classic/Types.hs, dist/build/Network/Wai/Application/Classic/Types.o )
[ 7 of 15] Compiling Network.Wai.Application.Classic.Def ( Network/Wai/Application/Classic/Def.hs, dist/build/Network/Wai/Application/Classic/Def.o )
[ 8 of 15] Compiling Network.Wai.Application.Classic.Field ( Network/Wai/Application/Classic/Field.hs, dist/build/Network/Wai/Application/Classic/Field.o )
[ 9 of 15] Compiling Network.Wai.Application.Classic.CGI ( Network/Wai/Application/Classic/CGI.hs, dist/build/Network/Wai/Application/Classic/CGI.o )
[10 of 15] Compiling Network.Wai.Application.Classic.Redirect ( Network/Wai/Application/Classic/Redirect.hs, dist/build/Network/Wai/Application/Classic/Redirect.o )
[11 of 15] Compiling Network.Wai.Application.Classic.RevProxy ( Network/Wai/Application/Classic/RevProxy.hs, dist/build/Network/Wai/Application/Classic/RevProxy.o )

Network/Wai/Application/Classic/RevProxy.hs:68:5: error:
    Not in scope: ‘H.checkResponse’
    Module ‘Network.HTTP.Client’ does not export ‘checkResponse’.
builder for ‘/nix/store/b2z83cbxbwgsndgpklsd2f7lmpdhk925-wai-app-file-cgi-3.1.3.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/gxbr1gk4l3hsaxbp97x46x8bzj4mzsp6-mighttpd2-3.3.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/gxbr1gk4l3hsaxbp97x46x8bzj4mzsp6-mighttpd2-3.3.4.drv’ failed

Using ar found on system at:
/nix/store/nm9r5lymydnsrlxjn30ym2kix6mbyr19-binutils-2.27/bin/ar
No c2hs found
No cpphs found
Using gcc version 5.4.0 given by user at:
/nix/store/dp2nf60lqzy1kbhd78ndf5nm3fb3qicd-gcc-wrapper-5.4.0/bin/gcc
Using ghc version 8.0.1 found on system at:
/nix/store/njls663z633511jlz0pf79v98az32x2n-ghc-8.0.1/bin/ghc
Using ghc-pkg version 8.0.1 found on system at:
/nix/store/njls663z633511jlz0pf79v98az32x2n-ghc-8.0.1/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.17.2 found on system at:
/nix/store/njls663z633511jlz0pf79v98az32x2n-ghc-8.0.1/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/njls663z633511jlz0pf79v98az32x2n-ghc-8.0.1/bin/hpc
Using hsc2hs version 0.68 found on system at:
/nix/store/njls663z633511jlz0pf79v98az32x2n-ghc-8.0.1/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/i87sizgmy6p7gs455icp8nvqfiv5yldf-hscolour-1.24.1/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/dp2nf60lqzy1kbhd78ndf5nm3fb3qicd-gcc-wrapper-5.4.0/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using strip version 2.27 found on system at:
/nix/store/nm9r5lymydnsrlxjn30ym2kix6mbyr19-binutils-2.27/bin/strip
Using tar found on system at:
/nix/store/fs8qx9alnwxankf6jn09lraqan6diwf3-gnutar-1.29/bin/tar
No uhc found
building
Building wai-app-file-cgi-3.1.3...
Preprocessing library wai-app-file-cgi-3.1.3...
[ 1 of 15] Compiling Network.Wai.Application.Classic.Lang ( Network/Wai/Application/Classic/Lang.hs, dist/build/Network/Wai/Application/Classic/Lang.o )
[ 2 of 15] Compiling Network.Wai.Application.Classic.EventSource ( Network/Wai/Application/Classic/EventSource.hs, dist/build/Network/Wai/Application/Classic/EventSource.o )
[ 3 of 15] Compiling Network.Wai.Application.Classic.Conduit ( Network/Wai/Application/Classic/Conduit.hs, dist/build/Network/Wai/Application/Classic/Conduit.o )
[ 4 of 15] Compiling Network.Wai.Application.Classic.Header ( Network/Wai/Application/Classic/Header.hs, dist/build/Network/Wai/Application/Classic/Header.o )
[ 5 of 15] Compiling Network.Wai.Application.Classic.Path ( Network/Wai/Application/Classic/Path.hs, dist/build/Network/Wai/Application/Classic/Path.o )
[ 6 of 15] Compiling Network.Wai.Application.Classic.Types ( Network/Wai/Application/Classic/Types.hs, dist/build/Network/Wai/Application/Classic/Types.o )
[ 7 of 15] Compiling Network.Wai.Application.Classic.Def ( Network/Wai/Application/Classic/Def.hs, dist/build/Network/Wai/Application/Classic/Def.o )
[ 8 of 15] Compiling Network.Wai.Application.Classic.Field ( Network/Wai/Application/Classic/Field.hs, dist/build/Network/Wai/Application/Classic/Field.o )
[ 9 of 15] Compiling Network.Wai.Application.Classic.CGI ( Network/Wai/Application/Classic/CGI.hs, dist/build/Network/Wai/Application/Classic/CGI.o )
[10 of 15] Compiling Network.Wai.Application.Classic.Redirect ( Network/Wai/Application/Classic/Redirect.hs, dist/build/Network/Wai/Application/Classic/Redirect.o )
[11 of 15] Compiling Network.Wai.Application.Classic.RevProxy ( Network/Wai/Application/Classic/RevProxy.hs, dist/build/Network/Wai/Application/Classic/RevProxy.o )

Network/Wai/Application/Classic/RevProxy.hs:68:5: error:
    Not in scope: ‘H.checkResponse’
    Module ‘Network.HTTP.Client’ does not export ‘checkResponse’.
builder for ‘/nix/store/b2z83cbxbwgsndgpklsd2f7lmpdhk925-wai-app-file-cgi-3.1.3.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/gxbr1gk4l3hsaxbp97x46x8bzj4mzsp6-mighttpd2-3.3.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/gxbr1gk4l3hsaxbp97x46x8bzj4mzsp6-mighttpd2-3.3.4.drv’ failed
```
## Technical details
- System: NixOS `16.09.741.354fd37 (Flounder)`
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: "16.09.741.354fd37"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19611
