From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compilation with stack fails because argument list to hsc2hs is too long
Date: Sun, 18 Nov 2018 02:39:34 +0000
Message-ID: <49206.c439663141@nixpkgs.nixlore.dev>
In-Reply-To: <49206@nixpkgs.nixlore.dev>
References: <49206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49206#issuecomment-439663141
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got some free time this weekend so I've tried to come up with a way to reliably reproduce this on NixOS.  Here's the method I've come up with.  You need `stack` installed.  I am installing `stack-1.9.1` from the latest nixpkgs master branch:

1. Run my `update-hledger-monthly` script from here:

    https://github.com/cdepillabout/docs/blob/6fb5b2a2ef09a2a64b10fbc0ee72ae969263a73c/code/update-hledger-monthly.hs

    You should be able to run this just with `./update-hledger-monthly.hs`.

    This will compile about 60 haskell packages in lts-12.14, but the script itself won't do anything as long as you don't give it any arguments.  

2. Run my XMonad build script:

    https://github.com/cdepillabout/docs/tree/1fe6e0eb5be25789e79bc95ab65c0015c258658e/dot_files/dot_xmonad

    Copy the three above files to the `~/.xmonad/` directory and then run `./build`.  This should build an XMonad binary.  This installs about 60 packages from lts-12.14.

3. Try to compile Termonad:

    Clone Termonad: `git clone git@github.com:cdepillabout/termonad.git`.  Try to build this with `stack build` (or `stack build --cabal-verbose`).

This should fail with the following error when trying to build the `haskell-gi` package:

```
haskell-gi-0.21.5: configure
haskell-gi-0.21.5: build

--  While building package haskell-gi-0.21.5 using:
      /home/illabout/.stack/setup-exe-cache/x86_64-linux-nix/Cabal-simple_mPHDZzAJ_2.2.0.1_ghc-8.4.3 --verbose --builddir=.stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1 build --ghc-options " -ddump-hi -ddump-to-file"
    Process exited with code: ExitFailure 1
    Logs have been written to: /home/illabout/git/termonad/.stack-work/logs/haskell-gi-0.21.5.log

    Using Parsec parser
    Configuring haskell-gi-0.21.5...
    Dependency Cabal ==2.2.0.1: using Cabal-2.2.0.1
    Dependency attoparsec ==0.13.2.2: using attoparsec-0.13.2.2
    Dependency base ==4.11.1.0: using base-4.11.1.0
    Dependency bytestring ==0.10.8.2: using bytestring-0.10.8.2
    Dependency containers ==0.5.11.0: using containers-0.5.11.0
    Dependency directory ==1.3.1.5: using directory-1.3.1.5
    Dependency filepath ==1.4.2: using filepath-1.4.2
    Dependency haskell-gi-base ==0.21.4: using haskell-gi-base-0.21.4
    Dependency mtl ==2.2.2: using mtl-2.2.2
    Dependency pretty-show ==1.7: using pretty-show-1.7
    Dependency process ==1.6.3.0: using process-1.6.3.0
    Dependency regex-tdfa ==1.2.3.1: using regex-tdfa-1.2.3.1
    Dependency safe ==0.3.17: using safe-0.3.17
    Dependency text ==1.2.3.1: using text-1.2.3.1
    Dependency transformers ==0.5.5.0: using transformers-0.5.5.0
    Dependency xdg-basedir ==0.2.2: using xdg-basedir-0.2.2
    Dependency xml-conduit ==1.8.0.1: using xml-conduit-1.8.0.1
    Dependency gobject-introspection-1.0 >=1.32: using version 1.56.0
    Dependency gobject-2.0 >=2.32: using version 2.56.0
    Source component graph: component lib
    Configured component graph:
        component haskell-gi-0.21.5-3KJqKCmAlie768dvIWSfgQ
            include base-4.11.1.0
            include haskell-gi-base-0.21.4-8LMX5ZxYtUDBydiBT2uxKL
            include Cabal-2.2.0.1-FxCc0EZHCjFFtbI0fQDg8Q
            include attoparsec-0.13.2.2-4Pinsgh4vTk6NhkexjmpGO
            include containers-0.5.11.0
            include directory-1.3.1.5
            include filepath-1.4.2
            include mtl-2.2.2
            include transformers-0.5.5.0
            include pretty-show-1.7-LW9AeVv4rnVJlF0xEqDucF
            include process-1.6.3.0
            include safe-0.3.17-HEmZRpXGD3s2ywM3rHJ1ur
            include bytestring-0.10.8.2
            include xdg-basedir-0.2.2-I9cOiu1LJdUGTkJ3k3nkuZ
            include xml-conduit-1.8.0.1-3H9S2eI7VYM7qug8IQKJnw
            include regex-tdfa-1.2.3.1-Els0MxxgIzJ4ypVBjgoTSQ
            include text-1.2.3.1-8ApPkOe77J58YHRjtBm7I8
    Linked component graph:
        unit haskell-gi-0.21.5-3KJqKCmAlie768dvIWSfgQ
            include base-4.11.1.0
            include haskell-gi-base-0.21.4-8LMX5ZxYtUDBydiBT2uxKL
            include Cabal-2.2.0.1-FxCc0EZHCjFFtbI0fQDg8Q
            include attoparsec-0.13.2.2-4Pinsgh4vTk6NhkexjmpGO
            include containers-0.5.11.0
            include directory-1.3.1.5
            include filepath-1.4.2
            include mtl-2.2.2
            include transformers-0.5.5.0
            include pretty-show-1.7-LW9AeVv4rnVJlF0xEqDucF
            include process-1.6.3.0
            include safe-0.3.17-HEmZRpXGD3s2ywM3rHJ1ur
            include bytestring-0.10.8.2
            include xdg-basedir-0.2.2-I9cOiu1LJdUGTkJ3k3nkuZ
            include xml-conduit-1.8.0.1-3H9S2eI7VYM7qug8IQKJnw
            include regex-tdfa-1.2.3.1-Els0MxxgIzJ4ypVBjgoTSQ
            include text-1.2.3.1-8ApPkOe77J58YHRjtBm7I8
            Data.GI.CodeGen.API=haskell-gi-0.21.5-3KJqKCmAlie768dvIWSfgQ:Data.GI.CodeGen.API...Data.GI.GIR.XMLUtils=haskell-gi-0.21.5-3KJqKCmAlie768dvIWSfgQ:Data.GI.GIR.XMLUtils
    Ready component graph:
        definite haskell-gi-0.21.5-3KJqKCmAlie768dvIWSfgQ
            depends base-4.11.1.0
            depends haskell-gi-base-0.21.4-8LMX5ZxYtUDBydiBT2uxKL
            depends Cabal-2.2.0.1-FxCc0EZHCjFFtbI0fQDg8Q
            depends attoparsec-0.13.2.2-4Pinsgh4vTk6NhkexjmpGO
            depends containers-0.5.11.0
            depends directory-1.3.1.5
            depends filepath-1.4.2
            depends mtl-2.2.2
            depends transformers-0.5.5.0
            depends pretty-show-1.7-LW9AeVv4rnVJlF0xEqDucF
            depends process-1.6.3.0
            depends safe-0.3.17-HEmZRpXGD3s2ywM3rHJ1ur
            depends bytestring-0.10.8.2
            depends xdg-basedir-0.2.2-I9cOiu1LJdUGTkJ3k3nkuZ
            depends xml-conduit-1.8.0.1-3H9S2eI7VYM7qug8IQKJnw
            depends regex-tdfa-1.2.3.1-Els0MxxgIzJ4ypVBjgoTSQ
            depends text-1.2.3.1-8ApPkOe77J58YHRjtBm7I8
    Using Cabal-2.2.0.1 compiled by ghc-8.4
    Using compiler: ghc-8.4.3
    Using install prefix: /home/illabout/.cabal
    Executables installed in:
    /home/illabout/.stack/snapshots/x86_64-linux-nix/lts-12.13/8.4.3/bin
    Libraries installed in:
    /home/illabout/.stack/snapshots/x86_64-linux-nix/lts-12.13/8.4.3/lib/x86_64-linux-ghc-8.4.3/haskell-gi-0.21.5-3KJqKCmAlie768dvIWSfgQ
    Dynamic Libraries installed in:
    /home/illabout/.stack/snapshots/x86_64-linux-nix/lts-12.13/8.4.3/lib/x86_64-linux-ghc-8.4.3
    Private executables installed in:
    /home/illabout/.stack/snapshots/x86_64-linux-nix/lts-12.13/8.4.3/libexec/x86_64-linux-ghc-8.4.3/haskell-gi-0.21.5
    Data files installed in:
    /home/illabout/.stack/snapshots/x86_64-linux-nix/lts-12.13/8.4.3/share/x86_64-linux-ghc-8.4.3/haskell-gi-0.21.5
    Documentation installed in:
    /home/illabout/.stack/snapshots/x86_64-linux-nix/lts-12.13/8.4.3/doc/haskell-gi-0.21.5
    Configuration files installed in:
    /home/illabout/.stack/snapshots/x86_64-linux-nix/lts-12.13/8.4.3/etc
    No alex found
    Using ar found on system at:
    /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/ar
    No c2hs found
    No cpphs found
    No doctest found
    Using gcc version 7.3.0 found on system at:
    /nix/store/10yq7kwlvbc6h658izmrlsspry1g9f3c-gcc-wrapper-7.3.0/bin/cc
    Using ghc version 8.4.3 given by user at:
    /nix/store/f31slvv0xydlgf6jhvkyz5m6xchsa54q-ghc-8.4.3/bin/ghc
    Using ghc-pkg version 8.4.3 given by user at:
    /nix/store/f31slvv0xydlgf6jhvkyz5m6xchsa54q-ghc-8.4.3/bin/ghc-pkg
    No ghcjs found
    No ghcjs-pkg found
    No greencard found
    Using haddock version 2.20.0 found on system at:
    /nix/store/f31slvv0xydlgf6jhvkyz5m6xchsa54q-ghc-8.4.3/bin/haddock
    Using happy version 1.19.9 found on system at:
    /home/illabout/.stack/snapshots/x86_64-linux-nix/lts-12.13/8.4.3/bin/happy
    Using haskell-suite found on system at: haskell-suite-dummy-location
    Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
    No hmake found
    Using hpc version 0.67 found on system at:
    /nix/store/f31slvv0xydlgf6jhvkyz5m6xchsa54q-ghc-8.4.3/bin/hpc
    Using hsc2hs version 0.68.3 found on system at:
    /nix/store/f31slvv0xydlgf6jhvkyz5m6xchsa54q-ghc-8.4.3/bin/hsc2hs
    No hscolour found
    No jhc found
    Using ld found on system at:
    /nix/store/an3icm1hajqx1lld6n8q4qr40nwbs544-binutils-wrapper-2.30/bin/ld
    No lhc found
    No lhc-pkg found
    Using pkg-config version 0.29.2 found on system at:
    /nix/store/zkakybl5c3r4rwgc129238ivlbxi6p5a-pkg-config-0.29.2/bin/pkg-config
    Using runghc version 8.4.3 found on system at:
    /nix/store/f31slvv0xydlgf6jhvkyz5m6xchsa54q-ghc-8.4.3/bin/runghc
    Using strip version 2.30 found on system at:
    /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
    Using tar found on system at:
    /nix/store/y9nwn094yhwkg11pdl1w3427lyk9nvg3-gnutar-1.30/bin/tar
    No uhc found
    Component build order: library
    /nix/store/f31slvv0xydlgf6jhvkyz5m6xchsa54q-ghc-8.4.3/bin/ghc-pkg init .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/package.conf.inplace
    creating .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build
    creating .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/autogen
    creating .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/autogen
    Preprocessing library for haskell-gi-0.21.5..
    creating .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/Data/GI/CodeGen
    creating .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/Data/GI
    creating .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/Data
    creating .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/Data/GI
    creating .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/Data/GI/CodeGen
    /nix/store/f31slvv0xydlgf6jhvkyz5m6xchsa54q-ghc-8.4.3/bin/hsc2hs '--cc=/nix/store/10yq7kwlvbc6h658izmrlsspry1g9f3c-gcc-wrapper-7.3.0/bin/cc' ... '--lflag=-ldl' -o .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/Data/GI/CodeGen/GType.hs lib/Data/GI/CodeGen/GType.hsc
    gcc: error trying to exec '/nix/store/6qmfmricr58bjivgr16y9sjisakdykag-gcc-7.3.0/libexec/gcc/x86_64-unknown-linux-gnu/7.3.0/cc1': execv: Argument list too long
    compiling .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/Data/GI/CodeGen/GType_hsc_make.c failed (exit code 1)
    command was: /nix/store/10yq7kwlvbc6h658izmrlsspry1g9f3c-gcc-wrapper-7.3.0/bin/cc -c .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/Data/GI/CodeGen/GType_hsc_make.c -o .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/Data/GI/CodeGen/GType_hsc_make.o -fno-stack-protector ... -I/nix/store/f31slvv0xydlgf6jhvkyz5m6xchsa54q-ghc-8.4.3/lib/ghc-8.4.3/include -I/nix/store/f31slvv0xydlgf6jhvkyz5m6xchsa54q-ghc-8.4.3/lib/ghc-8.4.3/include/
```

The `hsc2hs` line (4th to the end) was actually 926,359 characters long, but I've elided the middle.  There were 11,509 individual flags.  However, there were only 435 unique flags.  The rest were repeats.

Here is the full list of unique flags.  Nothing looks too strange.  The only strange thing is that there were originally tons of repeats:

https://gist.github.com/cdepillabout/0a7d79e5bf856bd8d14ca9ab271bc488

The last line (`command was: ...`) was actually 192,332 characters long.
