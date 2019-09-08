From: "mujx" <mujx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build OpenAL from haskellPackages on Darwin
Date: Sun, 08 Sep 2019 10:56:22 +0000
Message-ID: <68306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68306
X-GitHub-Login: mujx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `haskellPackages.OpenAL` package fails to be built on Darwin.

**To Reproduce**
Steps to reproduce the behavior:
`nix-shell --pure -p haskellPackages.OpenAL`

**Expected behavior**
I should get a shell with OpenAL available.

**Additional context**
```
these derivations will be built:
  /nix/store/brw06cbz8gprniav2s8kis9fgmdv9v5a-OpenAL-1.7.0.5.drv
building '/nix/store/brw06cbz8gprniav2s8kis9fgmdv9v5a-OpenAL-1.7.0.5.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/x56kf53r6dq2mzphsmbbvaj7xz2av5jn-ghc-8.6.5.
unpacking sources
unpacking source archive /nix/store/inlr596i8lahpll1zm5rx2k70s9vf8bf-OpenAL-1.7.0.5.tar.gz
source root is OpenAL-1.7.0.5
setting SOURCE_DATE_EPOCH to timestamp 1560182375 of file OpenAL-1.7.0.5/CHANGELOG.md
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/private/var/folders/kt/wr5mfs093_d4xcr_mn7bfhs00000gn/T/nix-build-OpenAL-1.7.0.5.drv-0/setup-package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /private/var/folders/kt/wr5mfs093_d4xcr_mn7bfhs00000gn/T/nix-build-OpenAL-1.7.0.5.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/rrklixalz6kjdzb2q2p79ma0gmmrs77g-OpenAL-1.7.0.5 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/cdd3fa2s1hla1nd5hdgdlsxszivwhyif-OpenAL-1.7.0.5-doc/share/doc/OpenAL-1.7.0.5 --with-gcc=clang --package-db=/private/var/folders/kt/wr5mfs093_d4xcr_mn7bfhs00000gn/T/nix-build-OpenAL-1.7.0.5.drv-0/package.conf.d --ghc-option=-j4 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --extra-include-dirs=/nix/store/a7hkzhdznkwg64bqzkrl86n2bidqrhk6-libc++-7.1.0/include --extra-lib-dirs=/nix/store/a7hkzhdznkwg64bqzkrl86n2bidqrhk6-libc++-7.1.0/lib --extra-include-dirs=/nix/store/d87kgg4fdp44a6q0db569yd8v4kgs28y-libc++abi-7.1.0/include --extra-lib-dirs=/nix/store/d87kgg4fdp44a6q0db569yd8v4kgs28y-libc++abi-7.1.0/lib --extra-include-dirs=/nix/store/23kxdr8paqwqf20hb63hakwd46xrkr9v-compiler-rt-7.1.0-dev/include --extra-lib-dirs=/nix/store/7hmdg7p83zp7g8dbxcb9p2idsaxgyclj-compiler-rt-7.1.0/lib --extra-lib-dirs=/nix/store/lvjjqgfwq07rhlxd05g3ypjw72mxcly1-ncurses-6.1-20190112/lib --extra-lib-dirs=/nix/store/4w2i8qws684c5xphd26pqxm0c0m77z58-libffi-3.2.1/lib --extra-lib-dirs=/nix/store/6xgz402jd13kimnnhdvgcnlvgazn1lll-gmp-6.1.2/lib --extra-include-dirs=/nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/include --extra-lib-dirs=/nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib --extra-include-dirs=/nix/store/7v7m4ly26plrnl279pmyd0xvqa17761h-openal-soft-1.19.1/include --extra-lib-dirs=/nix/store/7v7m4ly26plrnl279pmyd0xvqa17761h-openal-soft-1.19.1/lib --extra-framework-dirs=/nix/store/jl1cbqb4i3ixca52g171kmh827aqly9g-apple-framework-OpenGL/Library/Frameworks --extra-framework-dirs=/nix/store/jl1cbqb4i3ixca52g171kmh827aqly9g-apple-framework-OpenGL/Library/Frameworks --extra-framework-dirs=/nix/store/my8mfx7yn0lqcx8hp6nmcaqzj73xag1b-swift-corefoundation/Library/Frameworks
Using Parsec parser
Configuring OpenAL-1.7.0.5...
Flags chosen: buildexamples=False, usenativewindowslibraries=True
Dependency ObjectName ==1.1.*: using ObjectName-1.1.0.1
Dependency OpenGL >=2.12 && <3.1: using OpenGL-3.0.3.0
Dependency StateVar >=1.1 && <1.3: using StateVar-1.2
Dependency base >=3 && <5: using base-4.12.0.0
Dependency transformers >=0.2 && <0.6: using transformers-0.5.6.2
Source component graph: component lib
Configured component graph:
    component OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T
        include ObjectName-1.1.0.1-CDTV8Pj4rLtHGU6QO0tv1T
        include OpenGL-3.0.3.0-ELdQNCl6lO836j5DaX9sJs
        include StateVar-1.2-OvQScUJdslB4HgRfOXUfu
        include base-4.12.0.0
        include transformers-0.5.6.2
Linked component graph:
    unit OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T
        include ObjectName-1.1.0.1-CDTV8Pj4rLtHGU6QO0tv1T
        include OpenGL-3.0.3.0-ELdQNCl6lO836j5DaX9sJs
        include StateVar-1.2-OvQScUJdslB4HgRfOXUfu
        include base-4.12.0.0
        include transformers-0.5.6.2
        Sound.OpenAL=OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T:Sound.OpenAL,Sound.OpenAL.AL=OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T:Sound.OpenAL.AL,Sound.OpenAL.AL.Attenuation=OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T:Sound.OpenAL.AL.Attenuation,Sound.OpenAL.AL.BasicTypes=OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T:Sound.OpenAL.AL.BasicTypes,Sound.OpenAL.AL.Buffer=OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T:Sound.OpenAL.AL.Buffer,Sound.OpenAL.AL.Doppler=OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T:Sound.OpenAL.AL.Doppler,Sound.OpenAL.AL.Errors=OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T:Sound.OpenAL.AL.Errors,Sound.OpenAL.AL.Extensions=OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T:Sound.OpenAL.AL.Extensions,Sound.OpenAL.AL.Listener=OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T:Sound.OpenAL.AL.Listener,Sound.OpenAL.AL.Source=OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T:Sound.OpenAL.AL.Source,Sound.OpenAL.AL.StringQueries=OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T:Sound.OpenAL.AL.StringQueries,Sound.OpenAL.ALC=OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T:Sound.OpenAL.ALC,Sound.OpenAL.ALC.BasicTypes=OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T:Sound.OpenAL.ALC.BasicTypes,Sound.OpenAL.ALC.Capture=OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T:Sound.OpenAL.ALC.Capture,Sound.OpenAL.ALC.Context=OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T:Sound.OpenAL.ALC.Context,Sound.OpenAL.ALC.Device=OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T:Sound.OpenAL.ALC.Device,Sound.OpenAL.ALC.Errors=OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T:Sound.OpenAL.ALC.Errors,Sound.OpenAL.ALC.Extensions=OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T:Sound.OpenAL.ALC.Extensions
Ready component graph:
    definite OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T
        depends ObjectName-1.1.0.1-CDTV8Pj4rLtHGU6QO0tv1T
        depends OpenGL-3.0.3.0-ELdQNCl6lO836j5DaX9sJs
        depends StateVar-1.2-OvQScUJdslB4HgRfOXUfu
        depends base-4.12.0.0
        depends transformers-0.5.6.2
Using Cabal-2.4.0.1 compiled by ghc-8.6
Using compiler: ghc-8.6.5
Using install prefix:
/nix/store/rrklixalz6kjdzb2q2p79ma0gmmrs77g-OpenAL-1.7.0.5
Executables installed in:
/nix/store/rrklixalz6kjdzb2q2p79ma0gmmrs77g-OpenAL-1.7.0.5/bin
Libraries installed in:
/nix/store/rrklixalz6kjdzb2q2p79ma0gmmrs77g-OpenAL-1.7.0.5/lib/ghc-8.6.5/x86_64-osx-ghc-8.6.5/OpenAL-1.7.0.5-G4myxuCSRQiE8Ooc8Kn67T
Dynamic Libraries installed in:
/nix/store/rrklixalz6kjdzb2q2p79ma0gmmrs77g-OpenAL-1.7.0.5/lib/ghc-8.6.5/x86_64-osx-ghc-8.6.5
Private executables installed in:
/nix/store/rrklixalz6kjdzb2q2p79ma0gmmrs77g-OpenAL-1.7.0.5/libexec/x86_64-osx-ghc-8.6.5/OpenAL-1.7.0.5
Data files installed in:
/nix/store/rrklixalz6kjdzb2q2p79ma0gmmrs77g-OpenAL-1.7.0.5/share/x86_64-osx-ghc-8.6.5/OpenAL-1.7.0.5
Documentation installed in:
/nix/store/cdd3fa2s1hla1nd5hdgdlsxszivwhyif-OpenAL-1.7.0.5-doc/share/doc/OpenAL-1.7.0.5
Configuration files installed in:
/nix/store/rrklixalz6kjdzb2q2p79ma0gmmrs77g-OpenAL-1.7.0.5/etc
No alex found
Using ar found on system at:
/nix/store/dfij7bi18mjvk62bk2m7wxfv34wydq1v-cctools-binutils-darwin/bin/ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 4.2.1 given by user at:
/nix/store/nl1px9pl8j9kvjd8q12hdfdi02jqlaai-clang-wrapper-7.1.0/bin/clang
Using ghc version 8.6.5 found on system at:
/nix/store/x56kf53r6dq2mzphsmbbvaj7xz2av5jn-ghc-8.6.5/bin/ghc
Using ghc-pkg version 8.6.5 found on system at:
/nix/store/x56kf53r6dq2mzphsmbbvaj7xz2av5jn-ghc-8.6.5/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.22.0 found on system at:
/nix/store/x56kf53r6dq2mzphsmbbvaj7xz2av5jn-ghc-8.6.5/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/x56kf53r6dq2mzphsmbbvaj7xz2av5jn-ghc-8.6.5/bin/hpc
Using hsc2hs version 0.68.5 found on system at:
/nix/store/x56kf53r6dq2mzphsmbbvaj7xz2av5jn-ghc-8.6.5/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/ifvi55qypv5rbbvnqyjj56z7l04wd46d-hscolour-1.24.4/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/vpa7iia1g3i8yknzxmrf2l9nqnakh8zv-cctools-binutils-darwin-wrapper/bin/ld
No pkg-config found
Using runghc version 8.6.5 found on system at:
/nix/store/x56kf53r6dq2mzphsmbbvaj7xz2av5jn-ghc-8.6.5/bin/runghc
Using strip found on system at:
/nix/store/dfij7bi18mjvk62bk2m7wxfv34wydq1v-cctools-binutils-darwin/bin/strip
Using tar found on system at:
/nix/store/nxl82892dckb3rcwzxfkzbfyrj0qzny3-gnutar-1.32/bin/tar
No uhc found
building
Preprocessing library for OpenAL-1.7.0.5..
Building library for OpenAL-1.7.0.5..
[ 1 of 30] Compiling Sound.OpenAL.AL.PeekPoke ( src/Sound/OpenAL/AL/PeekPoke.hs, dist/build/Sound/OpenAL/AL/PeekPoke.o )
[ 2 of 30] Compiling Sound.OpenAL.Config ( src/Sound/OpenAL/Config.hs, dist/build/Sound/OpenAL/Config.o )
[ 3 of 30] Compiling Sound.OpenAL.ALC.BasicTypes ( src/Sound/OpenAL/ALC/BasicTypes.hs, dist/build/Sound/OpenAL/ALC/BasicTypes.o )
[ 4 of 30] Compiling Sound.OpenAL.ALC.String ( src/Sound/OpenAL/ALC/String.hs, dist/build/Sound/OpenAL/ALC/String.o )
[ 5 of 30] Compiling Sound.OpenAL.AL.BasicTypes ( src/Sound/OpenAL/AL/BasicTypes.hs, dist/build/Sound/OpenAL/AL/BasicTypes.o )
[ 6 of 30] Compiling Sound.OpenAL.AL.String ( src/Sound/OpenAL/AL/String.hs, dist/build/Sound/OpenAL/AL/String.o )
[ 7 of 30] Compiling Sound.OpenAL.Constants ( src/Sound/OpenAL/Constants.hs, dist/build/Sound/OpenAL/Constants.o )
[ 8 of 30] Compiling Sound.OpenAL.ALC.ALCboolean ( src/Sound/OpenAL/ALC/ALCboolean.hs, dist/build/Sound/OpenAL/ALC/ALCboolean.o )
[ 9 of 30] Compiling Sound.OpenAL.ALC.QueryUtils ( src/Sound/OpenAL/ALC/QueryUtils.hs, dist/build/Sound/OpenAL/ALC/QueryUtils.o )
[10 of 30] Compiling Sound.OpenAL.ALC.Device ( src/Sound/OpenAL/ALC/Device.hs, dist/build/Sound/OpenAL/ALC/Device.o )
[11 of 30] Compiling Sound.OpenAL.ALC.Extensions ( src/Sound/OpenAL/ALC/Extensions.hs, dist/build/Sound/OpenAL/ALC/Extensions.o )
[12 of 30] Compiling Sound.OpenAL.ALC.Errors ( src/Sound/OpenAL/ALC/Errors.hs, dist/build/Sound/OpenAL/ALC/Errors.o )
[13 of 30] Compiling Sound.OpenAL.ALC.Context ( src/Sound/OpenAL/ALC/Context.hs, dist/build/Sound/OpenAL/ALC/Context.o )
[14 of 30] Compiling Sound.OpenAL.AL.SourceState ( src/Sound/OpenAL/AL/SourceState.hs, dist/build/Sound/OpenAL/AL/SourceState.o )
[15 of 30] Compiling Sound.OpenAL.AL.QueryUtils ( src/Sound/OpenAL/AL/QueryUtils.hs, dist/build/Sound/OpenAL/AL/QueryUtils.o )
[16 of 30] Compiling Sound.OpenAL.AL.StringQueries ( src/Sound/OpenAL/AL/StringQueries.hs, dist/build/Sound/OpenAL/AL/StringQueries.o )
[17 of 30] Compiling Sound.OpenAL.AL.Listener ( src/Sound/OpenAL/AL/Listener.hs, dist/build/Sound/OpenAL/AL/Listener.o )
[18 of 30] Compiling Sound.OpenAL.AL.Format ( src/Sound/OpenAL/AL/Format.hs, dist/build/Sound/OpenAL/AL/Format.o )
[19 of 30] Compiling Sound.OpenAL.AL.Errors ( src/Sound/OpenAL/AL/Errors.hs, dist/build/Sound/OpenAL/AL/Errors.o )
[20 of 30] Compiling Sound.OpenAL.AL.ALboolean ( src/Sound/OpenAL/AL/ALboolean.hs, dist/build/Sound/OpenAL/AL/ALboolean.o )
[21 of 30] Compiling Sound.OpenAL.AL.BufferInternal ( src/Sound/OpenAL/AL/BufferInternal.hs, dist/build/Sound/OpenAL/AL/BufferInternal.o )
[22 of 30] Compiling Sound.OpenAL.AL.Source ( src/Sound/OpenAL/AL/Source.hs, dist/build/Sound/OpenAL/AL/Source.o )
[23 of 30] Compiling Sound.OpenAL.AL.Attenuation ( src/Sound/OpenAL/AL/Attenuation.hs, dist/build/Sound/OpenAL/AL/Attenuation.o )
[24 of 30] Compiling Sound.OpenAL.AL.Extensions ( src/Sound/OpenAL/AL/Extensions.hs, dist/build/Sound/OpenAL/AL/Extensions.o )
[25 of 30] Compiling Sound.OpenAL.AL.Doppler ( src/Sound/OpenAL/AL/Doppler.hs, dist/build/Sound/OpenAL/AL/Doppler.o )
[26 of 30] Compiling Sound.OpenAL.AL.Buffer ( src/Sound/OpenAL/AL/Buffer.hs, dist/build/Sound/OpenAL/AL/Buffer.o )
[27 of 30] Compiling Sound.OpenAL.ALC.Capture ( src/Sound/OpenAL/ALC/Capture.hs, dist/build/Sound/OpenAL/ALC/Capture.o )
[28 of 30] Compiling Sound.OpenAL.ALC ( src/Sound/OpenAL/ALC.hs, dist/build/Sound/OpenAL/ALC.o )
[29 of 30] Compiling Sound.OpenAL.AL  ( src/Sound/OpenAL/AL.hs, dist/build/Sound/OpenAL/AL.o )
[30 of 30] Compiling Sound.OpenAL     ( src/Sound/OpenAL.hs, dist/build/Sound/OpenAL.o )
[ 1 of 30] Compiling Sound.OpenAL.AL.PeekPoke ( src/Sound/OpenAL/AL/PeekPoke.hs, dist/build/Sound/OpenAL/AL/PeekPoke.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[ 2 of 30] Compiling Sound.OpenAL.Config ( src/Sound/OpenAL/Config.hs, dist/build/Sound/OpenAL/Config.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[ 3 of 30] Compiling Sound.OpenAL.ALC.BasicTypes ( src/Sound/OpenAL/ALC/BasicTypes.hs, dist/build/Sound/OpenAL/ALC/BasicTypes.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[ 4 of 30] Compiling Sound.OpenAL.ALC.String ( src/Sound/OpenAL/ALC/String.hs, dist/build/Sound/OpenAL/ALC/String.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[ 5 of 30] Compiling Sound.OpenAL.AL.BasicTypes ( src/Sound/OpenAL/AL/BasicTypes.hs, dist/build/Sound/OpenAL/AL/BasicTypes.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[ 6 of 30] Compiling Sound.OpenAL.AL.String ( src/Sound/OpenAL/AL/String.hs, dist/build/Sound/OpenAL/AL/String.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[ 7 of 30] Compiling Sound.OpenAL.Constants ( src/Sound/OpenAL/Constants.hs, dist/build/Sound/OpenAL/Constants.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[ 8 of 30] Compiling Sound.OpenAL.ALC.ALCboolean ( src/Sound/OpenAL/ALC/ALCboolean.hs, dist/build/Sound/OpenAL/ALC/ALCboolean.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[ 9 of 30] Compiling Sound.OpenAL.ALC.QueryUtils ( src/Sound/OpenAL/ALC/QueryUtils.hs, dist/build/Sound/OpenAL/ALC/QueryUtils.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[10 of 30] Compiling Sound.OpenAL.ALC.Device ( src/Sound/OpenAL/ALC/Device.hs, dist/build/Sound/OpenAL/ALC/Device.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[11 of 30] Compiling Sound.OpenAL.ALC.Extensions ( src/Sound/OpenAL/ALC/Extensions.hs, dist/build/Sound/OpenAL/ALC/Extensions.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[12 of 30] Compiling Sound.OpenAL.ALC.Errors ( src/Sound/OpenAL/ALC/Errors.hs, dist/build/Sound/OpenAL/ALC/Errors.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[13 of 30] Compiling Sound.OpenAL.ALC.Context ( src/Sound/OpenAL/ALC/Context.hs, dist/build/Sound/OpenAL/ALC/Context.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[14 of 30] Compiling Sound.OpenAL.AL.SourceState ( src/Sound/OpenAL/AL/SourceState.hs, dist/build/Sound/OpenAL/AL/SourceState.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[15 of 30] Compiling Sound.OpenAL.AL.QueryUtils ( src/Sound/OpenAL/AL/QueryUtils.hs, dist/build/Sound/OpenAL/AL/QueryUtils.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[16 of 30] Compiling Sound.OpenAL.AL.StringQueries ( src/Sound/OpenAL/AL/StringQueries.hs, dist/build/Sound/OpenAL/AL/StringQueries.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[17 of 30] Compiling Sound.OpenAL.AL.Listener ( src/Sound/OpenAL/AL/Listener.hs, dist/build/Sound/OpenAL/AL/Listener.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[18 of 30] Compiling Sound.OpenAL.AL.Format ( src/Sound/OpenAL/AL/Format.hs, dist/build/Sound/OpenAL/AL/Format.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[19 of 30] Compiling Sound.OpenAL.AL.Errors ( src/Sound/OpenAL/AL/Errors.hs, dist/build/Sound/OpenAL/AL/Errors.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[20 of 30] Compiling Sound.OpenAL.AL.ALboolean ( src/Sound/OpenAL/AL/ALboolean.hs, dist/build/Sound/OpenAL/AL/ALboolean.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[21 of 30] Compiling Sound.OpenAL.AL.BufferInternal ( src/Sound/OpenAL/AL/BufferInternal.hs, dist/build/Sound/OpenAL/AL/BufferInternal.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[22 of 30] Compiling Sound.OpenAL.AL.Source ( src/Sound/OpenAL/AL/Source.hs, dist/build/Sound/OpenAL/AL/Source.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[23 of 30] Compiling Sound.OpenAL.AL.Attenuation ( src/Sound/OpenAL/AL/Attenuation.hs, dist/build/Sound/OpenAL/AL/Attenuation.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[24 of 30] Compiling Sound.OpenAL.AL.Extensions ( src/Sound/OpenAL/AL/Extensions.hs, dist/build/Sound/OpenAL/AL/Extensions.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[25 of 30] Compiling Sound.OpenAL.AL.Doppler ( src/Sound/OpenAL/AL/Doppler.hs, dist/build/Sound/OpenAL/AL/Doppler.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[26 of 30] Compiling Sound.OpenAL.AL.Buffer ( src/Sound/OpenAL/AL/Buffer.hs, dist/build/Sound/OpenAL/AL/Buffer.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[27 of 30] Compiling Sound.OpenAL.ALC.Capture ( src/Sound/OpenAL/ALC/Capture.hs, dist/build/Sound/OpenAL/ALC/Capture.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[28 of 30] Compiling Sound.OpenAL.ALC ( src/Sound/OpenAL/ALC.hs, dist/build/Sound/OpenAL/ALC.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[29 of 30] Compiling Sound.OpenAL.AL  ( src/Sound/OpenAL/AL.hs, dist/build/Sound/OpenAL/AL.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
[30 of 30] Compiling Sound.OpenAL     ( src/Sound/OpenAL.hs, dist/build/Sound/OpenAL.p_o )
ld: warning: /nix/store/ppa92cn6lfcpac8dynnbyq8frkx6mqab-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
ld: framework not found OpenAL
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
`cc' failed in phase `Linker'. (Exit code: 1)
builder for '/nix/store/brw06cbz8gprniav2s8kis9fgmdv9v5a-OpenAL-1.7.0.5.drv' failed with exit code 1
error: build of '/nix/store/brw06cbz8gprniav2s8kis9fgmdv9v5a-OpenAL-1.7.0.5.drv' failed
```
**Metadata**
```
- system: `"x86_64-darwin"`
- host os: `Darwin 18.7.0, macOS 10.14.6`
- multi-user?: `no`
- sandbox: `no`
- version: `nix-env (Nix) 2.2.2`
- channels(mujx): `"nixpkgs-19.09pre192076.4179ba049cf"`
- nixpkgs: `/Users/mujx/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - haskellPackages.OpenAL
# a list of nixos modules affected by the problem
module:
```
It seems that `pkgs.darwin.apple_sdk.frameworks.OpenAL` is missing from its `librarySystemDepends` field as I was able to build it with the following expression
```nix
{ mkDerivation, base, ObjectName, OpenGL, StateVar, stdenv
, transformers, darwin
}:
mkDerivation {
  pname = "OpenAL";
  version = "1.7.0.5";
  sha256 = "343a546d94f8d05008896be509149b94ad601c0b48a83dd9e26990a0e97af898";
  isLibrary = true;
  isExecutable = true;
  librarySystemDepends = [
    darwin.apple_sdk.frameworks.OpenAL
  ];
  libraryHaskellDepends = [
    base ObjectName OpenGL StateVar transformers
  ];
  homepage = "https://github.com/haskell-openal/ALUT";
  description = "A binding to the OpenAL cross-platform 3D audio API";
  license = stdenv.lib.licenses.bsd3;
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68306
