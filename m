From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build HsColour on OS X 10.10 (public beta, not dev preview)
Date: Sun, 10 Aug 2014 18:21:24 +0000
Message-ID: <3524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3524
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `gcc` and/or `ld` are not being passed the correct options. I moved my `config.nix` before running this so there shouldn't be any custom options interfering with the build. I suspect this affects other (most?) haskell packages, but I can never get past hscolour :)

Here's the full log, happy to provide any other details or work as a guinea pig.
```
installing `haskell-hscolour-ghc7.8.3-1.20.3-shared'
these derivations will be built:
  /nix/store/2pgz79lihcfqcqjk9h5jvnvfcgisnixk-haskell-hscolour-ghc7.8.3-1.20.3-shared.drv
  /nix/store/hfyik6yg148dcifhligm7kq1xbgp64vm-haskell-hscolour-ghc7.8.3-1.20.3-shared.drv
building path(s) `/nix/store/dnyvzh0kz416c496gjih06w5mylxjizj-haskell-hscolour-ghc7.8.3-1.20.3-shared'
[pbuilding /nix/store/dnyvzh0kz416c496gjih06w5mylxjizj-haskell-hscolour-ghc7.8.3-1.20.3-shared
[punpacking sources
[3punpacking source archive /nix/store/0vri8w4zd0176hs5lra8hc7nkh570q3d-hscolour-1.20.3.tar.gz
[qsource root is hscolour-1.20.3
[q[ppatching sources
[q[pconfiguring
[1 of 1] Compiling Main             ( Setup.hs, Setup.o )
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
Linking Setup ...
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
configure flags: --disable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests  --ghc-option=-rtsopts --ghc-option=-optl=-Wl,-headerpad_max_install_names
Configuring hscolour-1.20.3...
Dependency base <10: using base-4.7.0.1
Dependency containers -any: using containers-0.5.5.1
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
/nix/store/iz3cwycpp1523m8i5bgm4jaiwvgmsks3-ghc-7.8.3-wrapper/bin/ghc --info
Using Cabal-1.18.1.3 compiled by ghc-7.8
Using compiler: ghc-7.8.3
Using install prefix:
/nix/store/dnyvzh0kz416c496gjih06w5mylxjizj-haskell-hscolour-ghc7.8.3-1.20.3-shared
Binaries installed in:
/nix/store/dnyvzh0kz416c496gjih06w5mylxjizj-haskell-hscolour-ghc7.8.3-1.20.3-shared/bin
Libraries installed in:
/nix/store/dnyvzh0kz416c496gjih06w5mylxjizj-haskell-hscolour-ghc7.8.3-1.20.3-shared/lib/ghc-7.8.3/hscolour-1.20.3
Private binaries installed in:
/nix/store/dnyvzh0kz416c496gjih06w5mylxjizj-haskell-hscolour-ghc7.8.3-1.20.3-shared/libexec
Data files installed in:
/nix/store/dnyvzh0kz416c496gjih06w5mylxjizj-haskell-hscolour-ghc7.8.3-1.20.3-shared/share/x86_64-osx-ghc-7.8.3/hscolour-1.20.3
Documentation installed in:
/nix/store/dnyvzh0kz416c496gjih06w5mylxjizj-haskell-hscolour-ghc7.8.3-1.20.3-shared/share/doc/x86_64-osx-ghc-7.8.3/hscolour-1.20.3
Configuration files installed in:
/nix/store/dnyvzh0kz416c496gjih06w5mylxjizj-haskell-hscolour-ghc7.8.3-1.20.3-shared/etc
No alex found
Using ar found on system at:
/nix/store/p14qjms2b4rfycvpmwxrrflxndxraah4-native-darwin-cctools-wrapper/bin/ar
No c2hs found
No cpphs found
No ffihugs found
Using gcc version 4.8.3 found on system at:
/nix/store/dlj7395zr2rg37qm0hqplf2znis8zjl8-gcc-wrapper-4.8.3/bin/gcc
Using ghc version 7.8.3 found on system at:
/nix/store/iz3cwycpp1523m8i5bgm4jaiwvgmsks3-ghc-7.8.3-wrapper/bin/ghc
Using ghc-pkg version 7.8.3 found on system at:
/nix/store/iz3cwycpp1523m8i5bgm4jaiwvgmsks3-ghc-7.8.3-wrapper/bin/ghc-pkg
No greencard found
Using haddock version 0.14.3 found on system at:
/nix/store/mvaq80bjv98sspzsrk01ha3ybzz058ka-ghc-7.8.3/bin/haddock
No happy found
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/iz3cwycpp1523m8i5bgm4jaiwvgmsks3-ghc-7.8.3-wrapper/bin/hpc
Using hsc2hs version 0.67 found on system at:
/nix/store/iz3cwycpp1523m8i5bgm4jaiwvgmsks3-ghc-7.8.3-wrapper/bin/hsc2hs
No hscolour found
No hugs found
No jhc found
Using ld found on system at:
/nix/store/dlj7395zr2rg37qm0hqplf2znis8zjl8-gcc-wrapper-4.8.3/bin/ld
No lhc found
No lhc-pkg found
No nhc98 found
No pkg-config found
Using ranlib found on system at:
/nix/store/p14qjms2b4rfycvpmwxrrflxndxraah4-native-darwin-cctools-wrapper/bin/ranlib
Using strip found on system at:
/nix/store/p14qjms2b4rfycvpmwxrrflxndxraah4-native-darwin-cctools-wrapper/bin/strip
Using tar found on system at:
/nix/store/69zqxg4avnxdy2ws45mbih8yrcpaaxys-gnutar-1.27.1/bin/tar
No uhc found
[q[pbuilding
Building hscolour-1.20.3...
Preprocessing library hscolour-1.20.3...
[ 1 of 16] Compiling Language.Haskell.HsColour.General ( Language/Haskell/HsColour/General.hs, dist/build/Language/Haskell/HsColour/General.o )
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
[ 2 of 16] Compiling Language.Haskell.HsColour.Classify ( Language/Haskell/HsColour/Classify.hs, dist/build/Language/Haskell/HsColour/Classify.o )
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
[ 3 of 16] Compiling Language.Haskell.HsColour.Anchors ( Language/Haskell/HsColour/Anchors.hs, dist/build/Language/Haskell/HsColour/Anchors.o )
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
[ 4 of 16] Compiling Language.Haskell.HsColour.ColourHighlight ( Language/Haskell/HsColour/ColourHighlight.hs, dist/build/Language/Haskell/HsColour/ColourHighlight.o )
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
[ 5 of 16] Compiling Language.Haskell.HsColour.Output ( Language/Haskell/HsColour/Output.hs, dist/build/Language/Haskell/HsColour/Output.o )
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
[ 6 of 16] Compiling Language.Haskell.HsColour.ANSI ( Language/Haskell/HsColour/ANSI.hs, dist/build/Language/Haskell/HsColour/ANSI.o )

Language/Haskell/HsColour/ANSI.hs:62:10: Warning:
    No explicit implementation for
      ‘toEnum’
    In the instance declaration for ‘Enum Highlight’
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
[ 7 of 16] Compiling Language.Haskell.HsColour.Options ( Language/Haskell/HsColour/Options.hs, dist/build/Language/Haskell/HsColour/Options.o )
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
[ 8 of 16] Compiling Language.Haskell.HsColour.Colourise ( Language/Haskell/HsColour/Colourise.hs, dist/build/Language/Haskell/HsColour/Colourise.o )
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
[ 9 of 16] Compiling Language.Haskell.HsColour.TTY ( Language/Haskell/HsColour/TTY.hs, dist/build/Language/Haskell/HsColour/TTY.o )
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
[10 of 16] Compiling Language.Haskell.HsColour.HTML ( Language/Haskell/HsColour/HTML.hs, dist/build/Language/Haskell/HsColour/HTML.o )
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
[11 of 16] Compiling Language.Haskell.HsColour.CSS ( Language/Haskell/HsColour/CSS.hs, dist/build/Language/Haskell/HsColour/CSS.o )
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
[12 of 16] Compiling Language.Haskell.HsColour.ACSS ( Language/Haskell/HsColour/ACSS.hs, dist/build/Language/Haskell/HsColour/ACSS.o )
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
[13 of 16] Compiling Language.Haskell.HsColour.InlineCSS ( Language/Haskell/HsColour/InlineCSS.hs, dist/build/Language/Haskell/HsColour/InlineCSS.o )
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
[14 of 16] Compiling Language.Haskell.HsColour.LaTeX ( Language/Haskell/HsColour/LaTeX.hs, dist/build/Language/Haskell/HsColour/LaTeX.o )
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
[15 of 16] Compiling Language.Haskell.HsColour.MIRC ( Language/Haskell/HsColour/MIRC.hs, dist/build/Language/Haskell/HsColour/MIRC.o )
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
[16 of 16] Compiling Language.Haskell.HsColour ( Language/Haskell/HsColour.hs, dist/build/Language/Haskell/HsColour.o )
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
Warning: -rtsopts and -with-rtsopts have no effect with -shared.
    Call hs_init_ghc() from your main() function to set these options.
gcc: warning: couldn’t understand kern.osversion ‘14.0.0
ld: -rpath can only be used when targeting Mac OS X 10.5 or later
collect2: error: ld returned 1 exit status
[q[qbuilder for `/nix/store/2pgz79lihcfqcqjk9h5jvnvfcgisnixk-haskell-hscolour-ghc7.8.3-1.20.3-shared.drv' failed with exit code 1
cannot build derivation `/nix/store/hfyik6yg148dcifhligm7kq1xbgp64vm-haskell-hscolour-ghc7.8.3-1.20.3-shared.drv': 1 dependencies couldn't be built
error: build of `/nix/store/hfyik6yg148dcifhligm7kq1xbgp64vm-haskell-hscolour-ghc7.8.3-1.20.3-shared.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3524
