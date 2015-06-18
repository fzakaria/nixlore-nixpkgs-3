From: "PyroLagus" <PyroLagus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.xkbcommon does not build
Date: Thu, 18 Jun 2015 16:09:55 +0000
Message-ID: <8389.c113204696@nixpkgs.nixlore.dev>
In-Reply-To: <8389@nixpkgs.nixlore.dev>
References: <8389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8389#issuecomment-113204696
X-GitHub-Login: PyroLagus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When i replace all instances of xkbcommon (those that are not in quotes) with libxkbcommon between lines 134353 and 134370 and remove the xkbcommon = null in the braces, the build goes on longer before hitting an error. This time the erorr does not concern the compilation phase but the testing phase. If I replace xkbcommon = null from the braces with xkbcommons = libxkbcommon, I get the same testing error as when I replaced each instance of xkbcommon with libxkbcommon.
```
codehero@wheatley ~ % nix-env -f ./nixpkgs -iA haskellPackages.xkbcommon                                                                                                                      :(
installing ‘haskell-xkbcommon-0.0.1’
these derivations will be built:
  /nix/store/0fl2f9srlhsikzp853wa5a2wf0xm3kbm-haskell-xkbcommon-0.0.1.drv
building path(s) ‘/nix/store/f8iry9pwibdlmczrxfmank94c6rx4njv-haskell-xkbcommon-0.0.1’
setupCompilerEnvironmentPhase
Build with /nix/store/bc84hdk730zcdm1c9s5yf2ahpvm51lzp-ghc-7.10.1.
unpacking sources
unpacking source archive /nix/store/8r94zcd96d4wpvpwcja4kglp2j68kfss-xkbcommon-0.0.1.tar.gz
source root is xkbcommon-0.0.1
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-haskell-xkbcommon-0.0.1.drv-3/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-haskell-xkbcommon-0.0.1.drv-3/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/f8iry9pwibdlmczrxfmank94c6rx4njv-haskell-xkbcommon-0.0.1 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-haskell-xkbcommon-0.0.1.drv-3/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/f8iry9pwibdlmczrxfmank94c6rx4njv-haskell-xkbcommon-0.0.1/lib/ghc-7.10.1/xkbcommon-0.0.1 --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests --extra-include-dirs=/nix/store/jarcq2wf36619vs3lr9c9ap50v9icmgz-libxkbcommon-0.4.3/include --extra-lib-dirs=/nix/store/jarcq2wf36619vs3lr9c9ap50v9icmgz-libxkbcommon-0.4.3/lib
Configuring xkbcommon-0.0.1...
Dependency base <5: using base-4.8.0.0
Dependency bytestring -any: using bytestring-0.10.6.0
Dependency cpphs -any: using cpphs-1.19
Dependency data-flags -any: using data-flags-0.0.3.1
Dependency filepath -any: using filepath-1.4.0.0
Dependency process -any: using process-1.2.3.0
Dependency storable-record -any: using storable-record-0.0.3
Dependency template-haskell -any: using template-haskell-2.10.0.0
Dependency text -any: using text-1.2.1.1
Dependency transformers -any: using transformers-0.4.2.0
Dependency unix -any: using unix-2.7.1.0
Dependency xkbcommon -any: using xkbcommon-0.0.1
Using Cabal-1.22.2.0 compiled by ghc-7.10
Using compiler: ghc-7.10.1
Using install prefix:
/nix/store/f8iry9pwibdlmczrxfmank94c6rx4njv-haskell-xkbcommon-0.0.1
Binaries installed in:
/nix/store/f8iry9pwibdlmczrxfmank94c6rx4njv-haskell-xkbcommon-0.0.1/bin
Libraries installed in:
/nix/store/f8iry9pwibdlmczrxfmank94c6rx4njv-haskell-xkbcommon-0.0.1/lib/ghc-7.10.1/xkbcommon-0.0.1
Private binaries installed in:
/nix/store/f8iry9pwibdlmczrxfmank94c6rx4njv-haskell-xkbcommon-0.0.1/libexec
Data files installed in:
/nix/store/f8iry9pwibdlmczrxfmank94c6rx4njv-haskell-xkbcommon-0.0.1/share/x86_64-linux-ghc-7.10.1/xkbcommon-0.0.1
Documentation installed in:
/nix/store/f8iry9pwibdlmczrxfmank94c6rx4njv-haskell-xkbcommon-0.0.1/share/doc/x86_64-linux-ghc-7.10.1/xkbcommon-0.0.1
Configuration files installed in:
/nix/store/f8iry9pwibdlmczrxfmank94c6rx4njv-haskell-xkbcommon-0.0.1/etc
No alex found
Using ar found on system at:
/nix/store/yxg5zsjxp1l16xk7r23rayyc18fkxynk-binutils-2.23.1/bin/ar
No c2hs found
Using cpphs version 1.19 found on system at:
/nix/store/8mkh0b8dfzvy3zy0qwdb5wfg48l8hang-haskell-cpphs-1.19/bin/cpphs
Using gcc version 4.8.4 given by user at:
/nix/store/ylj1q31a7x3pvcraxk60dyv9y4wmwcrc-gcc-wrapper-4.8.4/bin/gcc
Using ghc version 7.10.1 found on system at:
/nix/store/bc84hdk730zcdm1c9s5yf2ahpvm51lzp-ghc-7.10.1/bin/ghc
Using ghc-pkg version 7.10.1 found on system at:
/nix/store/bc84hdk730zcdm1c9s5yf2ahpvm51lzp-ghc-7.10.1/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.16.0 found on system at:
/nix/store/bc84hdk730zcdm1c9s5yf2ahpvm51lzp-ghc-7.10.1/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/bc84hdk730zcdm1c9s5yf2ahpvm51lzp-ghc-7.10.1/bin/hpc
Using hsc2hs version 0.67 found on system at:
/nix/store/bc84hdk730zcdm1c9s5yf2ahpvm51lzp-ghc-7.10.1/bin/hsc2hs
Using hscolour version 1.22 found on system at:
/nix/store/g6mfdhbmwm0499n88bnzd32y96gmnfn9-hscolour-1.23/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/ylj1q31a7x3pvcraxk60dyv9y4wmwcrc-gcc-wrapper-4.8.4/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using strip version 2.23 found on system at:
/nix/store/yxg5zsjxp1l16xk7r23rayyc18fkxynk-binutils-2.23.1/bin/strip
Using tar found on system at:
/nix/store/blyc5sprbm85ph2fmksyhrqislp9j0im-gnutar-1.28/bin/tar
No uhc found
building
Building xkbcommon-0.0.1...
Preprocessing library xkbcommon-0.0.1...
[ 1 of 12] Compiling Text.XkbCommon.InternalTypes ( dist/build/Text/XkbCommon/InternalTypes.hs, dist/build/Text/XkbCommon/InternalTypes.o )
[ 2 of 12] Compiling Text.XkbCommon.ParseDefines ( Text/XkbCommon/ParseDefines.hs, dist/build/Text/XkbCommon/ParseDefines.o )
[ 3 of 12] Compiling Text.XkbCommon.KeycodeList ( Text/XkbCommon/KeycodeList.hs, dist/build/Text/XkbCommon/KeycodeList.o )
[ 4 of 12] Compiling Text.XkbCommon.ModList ( Text/XkbCommon/ModList.hs, dist/build/Text/XkbCommon/ModList.o )
[ 5 of 12] Compiling Text.XkbCommon.KeysymList ( Text/XkbCommon/KeysymList.hs, dist/build/Text/XkbCommon/KeysymList.o )
[ 6 of 12] Compiling Text.XkbCommon.Constants ( Text/XkbCommon/Constants.hs, dist/build/Text/XkbCommon/Constants.o )
[ 7 of 12] Compiling Text.XkbCommon.Keysym ( dist/build/Text/XkbCommon/Keysym.hs, dist/build/Text/XkbCommon/Keysym.o )
[ 8 of 12] Compiling Text.XkbCommon.KeyboardState ( dist/build/Text/XkbCommon/KeyboardState.hs, dist/build/Text/XkbCommon/KeyboardState.o )
[ 9 of 12] Compiling Text.XkbCommon.Keymap ( dist/build/Text/XkbCommon/Keymap.hs, dist/build/Text/XkbCommon/Keymap.o )
[10 of 12] Compiling Text.XkbCommon.Context ( dist/build/Text/XkbCommon/Context.hs, dist/build/Text/XkbCommon/Context.o )
[11 of 12] Compiling Text.XkbCommon.Types ( Text/XkbCommon/Types.hs, dist/build/Text/XkbCommon/Types.o )
[12 of 12] Compiling Text.XkbCommon   ( Text/XkbCommon.hs, dist/build/Text/XkbCommon.o )
In-place registering xkbcommon-0.0.1...
Preprocessing test suite 'context' for xkbcommon-0.0.1...
[1 of 2] Compiling Common           ( tests/Common.hs, dist/build/context/context-tmp/Common.dyn_o )
[2 of 2] Compiling Main             ( tests/context.hs, dist/build/context/context-tmp/Main.dyn_o )

tests/context.hs:9:1: Warning: Tab character

tests/context.hs:11:1: Warning: Tab character

tests/context.hs:12:1: Warning: Tab character

tests/context.hs:13:1: Warning: Tab character

tests/context.hs:14:1: Warning: Tab character

tests/context.hs:15:1: Warning: Tab character

tests/context.hs:16:1: Warning: Tab character
Linking dist/build/context/context ...
Preprocessing test suite 'filecomp' for xkbcommon-0.0.1...
[1 of 2] Compiling Common           ( tests/Common.hs, dist/build/filecomp/filecomp-tmp/Common.dyn_o )
[2 of 2] Compiling Main             ( tests/filecomp.hs, dist/build/filecomp/filecomp-tmp/Main.dyn_o )

tests/filecomp.hs:21:1: Warning: Tab character

tests/filecomp.hs:22:1: Warning: Tab character

tests/filecomp.hs:23:1: Warning: Tab character

tests/filecomp.hs:25:1: Warning: Tab character

tests/filecomp.hs:26:1: Warning: Tab character
Linking dist/build/filecomp/filecomp ...
Preprocessing test suite 'keyseq' for xkbcommon-0.0.1...
[1 of 2] Compiling Common           ( tests/Common.hs, dist/build/keyseq/keyseq-tmp/Common.dyn_o )
[2 of 2] Compiling Main             ( tests/keyseq.hs, dist/build/keyseq/keyseq-tmp/Main.dyn_o )
Linking dist/build/keyseq/keyseq ...
Preprocessing test suite 'keysym' for xkbcommon-0.0.1...
[1 of 2] Compiling Common           ( tests/Common.hs, dist/build/keysym/keysym-tmp/Common.dyn_o )
[2 of 2] Compiling Main             ( tests/keysym.hs, dist/build/keysym/keysym-tmp/Main.dyn_o )
Linking dist/build/keysym/keysym ...
Preprocessing test suite 'rulescomp' for xkbcommon-0.0.1...
[1 of 2] Compiling Common           ( tests/Common.hs, dist/build/rulescomp/rulescomp-tmp/Common.dyn_o )
[2 of 2] Compiling Main             ( tests/rulescomp.hs, dist/build/rulescomp/rulescomp-tmp/Main.dyn_o )
Linking dist/build/rulescomp/rulescomp ...
Preprocessing test suite 'state' for xkbcommon-0.0.1...
[1 of 2] Compiling Common           ( tests/Common.hs, dist/build/state/state-tmp/Common.dyn_o )
[2 of 2] Compiling Main             ( tests/state.hs, dist/build/state/state-tmp/Main.dyn_o )
Linking dist/build/state/state ...
Preprocessing test suite 'stringcomp' for xkbcommon-0.0.1...
[1 of 2] Compiling Common           ( tests/Common.hs, dist/build/stringcomp/stringcomp-tmp/Common.dyn_o )
[2 of 2] Compiling Main             ( tests/stringcomp.hs, dist/build/stringcomp/stringcomp-tmp/Main.dyn_o )

tests/stringcomp.hs:15:1: Warning: Tab character

tests/stringcomp.hs:16:1: Warning: Tab character
Linking dist/build/stringcomp/stringcomp ...
running tests
Running 7 test suites...
Test suite context: RUNNING...
context: user error (did not find data/ dir)
Test suite context: FAIL
Test suite logged to: dist/test/xkbcommon-0.0.1-context.log
Test suite filecomp: RUNNING...
filecomp: data/keymaps/basic.xkb: openFile: does not exist (No such file or directory)
Test suite filecomp: FAIL
Test suite logged to: dist/test/xkbcommon-0.0.1-filecomp.log
Test suite keyseq: RUNNING...
xkbcommon: ERROR: Couldn't find file "rules/evdev" in include paths
xkbcommon: ERROR: There are no include paths to search
xkbcommon: ERROR: 1 include paths could not be added:
xkbcommon: ERROR:   data/
xkbcommon: ERROR: Couldn't look up rules 'evdev', model 'evdev', layout 'us,il,ru,de', variant ',,phonetic,neo', options 'grp:alt_shift_toggle,grp:menu_toggle'
keyseq: Maybe.fromJust: Nothing
Test suite keyseq: FAIL
Test suite logged to: dist/test/xkbcommon-0.0.1-keyseq.log
Test suite keysym: RUNNING...
Test suite keysym: PASS
Test suite logged to: dist/test/xkbcommon-0.0.1-keysym.log
Test suite rulescomp: RUNNING...
xkbcommon: ERROR: Couldn't find file "rules/evdev" in include paths
xkbcommon: ERROR: There are no include paths to search
xkbcommon: ERROR: 1 include paths could not be added:
xkbcommon: ERROR:   data/
xkbcommon: ERROR: Couldn't look up rules 'evdev', model 'pc105', layout 'us,il,ru,ca', variant ',,,multix', options 'grp:alts_toggle,ctrl:nocaps,compose:rwin'
rulescomp: Maybe.fromJust: Nothing
Test suite rulescomp: FAIL
Test suite logged to: dist/test/xkbcommon-0.0.1-rulescomp.log
Test suite state: RUNNING...
xkbcommon: ERROR: Couldn't find file "rules/evdev" in include paths
xkbcommon: ERROR: There are no include paths to search
xkbcommon: ERROR: 1 include paths could not be added:
xkbcommon: ERROR:   data/
xkbcommon: ERROR: Couldn't look up rules 'evdev', model 'pc104', layout 'us,ru', variant '(null)', options 'grp:menu_toggle'
state: Maybe.fromJust: Nothing
Test suite state: FAIL
Test suite logged to: dist/test/xkbcommon-0.0.1-state.log
Test suite stringcomp: RUNNING...
stringcomp: data/keymaps/stringcomp.data: openFile: does not exist (No such file or directory)
Test suite stringcomp: FAIL
Test suite logged to: dist/test/xkbcommon-0.0.1-stringcomp.log
1 of 7 test suites (1 of 7 test cases) passed.
builder for ‘/nix/store/0fl2f9srlhsikzp853wa5a2wf0xm3kbm-haskell-xkbcommon-0.0.1.drv’ failed with exit code 1
error: build of ‘/nix/store/0fl2f9srlhsikzp853wa5a2wf0xm3kbm-haskell-xkbcommon-0.0.1.drv’ failed
```
