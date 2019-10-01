From: "mujx" <mujx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure of haskellPackages.proteaaudio on Darwin
Date: Tue, 01 Oct 2019 05:23:48 +0000
Message-ID: <70151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70151
X-GitHub-Login: mujx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `proteaaudio` package fails to build due to missing headers.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -f <nixpkgs> -iA haskellPackages.proteaaudio`

**Expected behavior**
The package should be built and installed.

**Additional context**
```
installing 'proteaaudio-0.7.1.0'
these derivations will be built:
  /nix/store/7b1m3mzxpzh48wx8g62n3nk0117y388w-proteaaudio-0.7.1.0.drv
building '/nix/store/7b1m3mzxpzh48wx8g62n3nk0117y388w-proteaaudio-0.7.1.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/w33daygg4j2gm8x6p8bs9zy7k9ql06qf-ghc-8.6.5.
unpacking sources
unpacking source archive /nix/store/w0x1357qizdfzwgfdngjv2gjjiswgikf-proteaaudio-0.7.1.0.tar.gz
source root is proteaaudio-0.7.1.0
setting SOURCE_DATE_EPOCH to timestamp 1543850702 of file proteaaudio-0.7.1.0/cbits/proteaaudio_binding.cpp
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/private/var/folders/kt/wr5mfs093_d4xcr_mn7bfhs00000gn/T/nix-build-proteaaudio-0.7.1.0.drv-0/setup-package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /private/var/folders/kt/wr5mfs093_d4xcr_mn7bfhs00000gn/T/nix-build-proteaaudio-0.7.1.0.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/20is0vvh7718n8zqpc3hk4kylg5da7mh-proteaaudio-0.7.1.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/z0mhkykmb57r8qih62m5hm3hhxr15fwx-proteaaudio-0.7.1.0-doc/share/doc/proteaaudio-0.7.1.0 --with-gcc=clang --package-db=/private/var/folders/kt/wr5mfs093_d4xcr_mn7bfhs00000gn/T/nix-build-proteaaudio-0.7.1.0.drv-0/package.conf.d --ghc-option=-j4 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --extra-include-dirs=/nix/store/iprdzgm8s9g0mflh7r7lik157hrkj3jh-libc++-7.1.0/include --extra-lib-dirs=/nix/store/iprdzgm8s9g0mflh7r7lik157hrkj3jh-libc++-7.1.0/lib --extra-include-dirs=/nix/store/wjkxbkrw9xns7idflvjwqfrl9q3ba5dq-libc++abi-7.1.0/include --extra-lib-dirs=/nix/store/wjkxbkrw9xns7idflvjwqfrl9q3ba5dq-libc++abi-7.1.0/lib --extra-include-dirs=/nix/store/lm1a223khsh5ryclca2xll75c33q9gpi-compiler-rt-7.1.0-dev/include --extra-lib-dirs=/nix/store/rlrck87bpn8lz5g3acbqi4d45fd4i49h-compiler-rt-7.1.0/lib --extra-lib-dirs=/nix/store/hbz737f5maz7f4cjxg6hwamhfnqs60yh-ncurses-6.1-20190112/lib --extra-lib-dirs=/nix/store/7xwr58a95hdrzsbzx5vvw81zhnr1idij-libffi-3.2.1/lib --extra-lib-dirs=/nix/store/6wykh4j9s89vcknsw2hp1pd19ca9qqq5-gmp-6.1.2/lib --extra-include-dirs=/nix/store/kqk2ybyyzh51gsan9j4gacbgyh9l5zv4-libiconv-osx-10.12.6/include --extra-lib-dirs=/nix/store/kqk2ybyyzh51gsan9j4gacbgyh9l5zv4-libiconv-osx-10.12.6/lib --extra-include-dirs=/nix/store/lzv8zh48rf926fad6nj5nfl92ml22vzy-libpulseaudio-12.2-dev/include --extra-lib-dirs=/nix/store/lzv8zh48rf926fad6nj5nfl92ml22vzy-libpulseaudio-12.2-dev/lib --extra-lib-dirs=/nix/store/hvg43d3zl46ykf1lnddmkfb0kvlc28ps-libpulseaudio-12.2/lib --extra-framework-dirs=/nix/store/c9vcl21gjw2yd4pz4ab5r3j9bnlcixdw-swift-corefoundation/Library/Frameworks
Using Parsec parser
Configuring proteaaudio-0.7.1.0...
Flags chosen: example=False
Dependency base ==4.*: using base-4.12.0.0
Dependency bytestring ==0.10.*: using bytestring-0.10.8.2
Source component graph: component lib
Configured component graph:
    component proteaaudio-0.7.1.0-5N5ibEiQvBfNzGwbj3MG5
        include base-4.12.0.0
        include bytestring-0.10.8.2
Linked component graph:
    unit proteaaudio-0.7.1.0-5N5ibEiQvBfNzGwbj3MG5
        include base-4.12.0.0
        include bytestring-0.10.8.2
        Sound.ProteaAudio=proteaaudio-0.7.1.0-5N5ibEiQvBfNzGwbj3MG5:Sound.ProteaAudio
Ready component graph:
    definite proteaaudio-0.7.1.0-5N5ibEiQvBfNzGwbj3MG5
        depends base-4.12.0.0
        depends bytestring-0.10.8.2
Using Cabal-2.4.0.1 compiled by ghc-8.6
Using compiler: ghc-8.6.5
Using install prefix:
/nix/store/20is0vvh7718n8zqpc3hk4kylg5da7mh-proteaaudio-0.7.1.0
Executables installed in:
/nix/store/20is0vvh7718n8zqpc3hk4kylg5da7mh-proteaaudio-0.7.1.0/bin
Libraries installed in:
/nix/store/20is0vvh7718n8zqpc3hk4kylg5da7mh-proteaaudio-0.7.1.0/lib/ghc-8.6.5/x86_64-osx-ghc-8.6.5/proteaaudio-0.7.1.0-5N5ibEiQvBfNzGwbj3MG5
Dynamic Libraries installed in:
/nix/store/20is0vvh7718n8zqpc3hk4kylg5da7mh-proteaaudio-0.7.1.0/lib/ghc-8.6.5/x86_64-osx-ghc-8.6.5
Private executables installed in:
/nix/store/20is0vvh7718n8zqpc3hk4kylg5da7mh-proteaaudio-0.7.1.0/libexec/x86_64-osx-ghc-8.6.5/proteaaudio-0.7.1.0
Data files installed in:
/nix/store/20is0vvh7718n8zqpc3hk4kylg5da7mh-proteaaudio-0.7.1.0/share/x86_64-osx-ghc-8.6.5/proteaaudio-0.7.1.0
Documentation installed in:
/nix/store/z0mhkykmb57r8qih62m5hm3hhxr15fwx-proteaaudio-0.7.1.0-doc/share/doc/proteaaudio-0.7.1.0
Configuration files installed in:
/nix/store/20is0vvh7718n8zqpc3hk4kylg5da7mh-proteaaudio-0.7.1.0/etc
No alex found
Using ar found on system at:
/nix/store/8wja3apgzfxb6sq9zlgcwbayzqbv81rg-cctools-binutils-darwin/bin/ar
Using c2hs version 0.28.6 found on system at:
/nix/store/q6xj5g4n3q1kjv9l194gmf8jg28682jk-c2hs-0.28.6/bin/c2hs
No cpphs found
No doctest found
Using gcc version 4.2.1 given by user at:
/nix/store/z298gvhxk2z8l0asyn1dxhbfgkyqbdzw-clang-wrapper-7.1.0/bin/clang
Using ghc version 8.6.5 found on system at:
/nix/store/w33daygg4j2gm8x6p8bs9zy7k9ql06qf-ghc-8.6.5/bin/ghc
Using ghc-pkg version 8.6.5 found on system at:
/nix/store/w33daygg4j2gm8x6p8bs9zy7k9ql06qf-ghc-8.6.5/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.22.0 found on system at:
/nix/store/w33daygg4j2gm8x6p8bs9zy7k9ql06qf-ghc-8.6.5/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/w33daygg4j2gm8x6p8bs9zy7k9ql06qf-ghc-8.6.5/bin/hpc
Using hsc2hs version 0.68.5 found on system at:
/nix/store/w33daygg4j2gm8x6p8bs9zy7k9ql06qf-ghc-8.6.5/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/yjgvla6qnay9g3a4d4p2s5hx2lmsciqv-hscolour-1.24.4/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/fppvpyp7f1018ca9bsxanmxlm0jha3z3-cctools-binutils-darwin-wrapper/bin/ld
No pkg-config found
Using runghc version 8.6.5 found on system at:
/nix/store/w33daygg4j2gm8x6p8bs9zy7k9ql06qf-ghc-8.6.5/bin/runghc
Using strip found on system at:
/nix/store/8wja3apgzfxb6sq9zlgcwbayzqbv81rg-cctools-binutils-darwin/bin/strip
Using tar found on system at:
/nix/store/nd7wmp6bw5w3pc5p1yfrf9g2m6bwajia-gnutar-1.32/bin/tar
No uhc found
building
Preprocessing library for proteaaudio-0.7.1.0..
Building library for proteaaudio-0.7.1.0..
[1 of 1] Compiling Sound.ProteaAudio ( dist/build/Sound/ProteaAudio.hs, dist/build/Sound/ProteaAudio.o )
[1 of 1] Compiling Sound.ProteaAudio ( dist/build/Sound/ProteaAudio.hs, dist/build/Sound/ProteaAudio.p_o )
ld: warning: /nix/store/kqk2ybyyzh51gsan9j4gacbgyh9l5zv4-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file

In file included from cbits/RtAudio.cpp:43:0: error: 

cbits/RtAudio.h:737:10: error:
     fatal error: 'CoreAudio/AudioHardware.h' file not found
    |
737 | #include <CoreAudio/AudioHardware.h>
    |          ^
#include <CoreAudio/AudioHardware.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
`cc' failed in phase `C Compiler'. (Exit code: 1)
builder for '/nix/store/7b1m3mzxpzh48wx8g62n3nk0117y388w-proteaaudio-0.7.1.0.drv' failed with exit code 1
error: build of '/nix/store/7b1m3mzxpzh48wx8g62n3nk0117y388w-proteaaudio-0.7.1.0.drv' failed
```
**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3`
 - channels(mujx): `"nixpkgs-20.03pre194957.bef773ed53f"`
 - nixpkgs: `/Users/mujx/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- haskellPackages.proteaaudio
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70151
