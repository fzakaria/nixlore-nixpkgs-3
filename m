From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: misc fixes
Date: Sat, 19 Dec 2026 19:24:28 +0000
Message-ID: <604748.c7873274842@nixpkgs.nixlore.dev>
In-Reply-To: <604748@nixpkgs.nixlore.dev>
References: <604748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604748#issuecomment-7873274842
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604748`
Commit: `90cfe93e6cf0faef35e5f3b20f4576ee69d2b03b`

---
### `x86_64-linux`

  ❌ 9 packages failed to build:

- haskellPackages.haskell-debug-adapter
- haskellPackages.pty-mcp-server
- haskellPackages.ghcide
- haskellPackages.hls-test-utils
- haskell-language-server
- haskellPackages.haskell-language-server (haskell.packages.ghc912.haskell-language-server)
- haskell.packages.ghc910.haskell-language-server
- haskell.packages.ghc98.haskell-language-server
- haskell.packages.ghc96.haskell-language-server

  ✅ 6 packages built:

- haskellPackages.basic-sop
- haskellPackages.ghc-debug-brick
- haskellPackages.generic-diff
- haskellPackages.hie-bios
- haskellPackages.generic-diff-instances
- haskellPackages.pms-infrastructure

---

haskellPackages.haskell-debug-adapter
<pre>        ‘startup_file’
      In the second argument of ‘($)’, namely
        ‘HIE.getCompilerOptions startup_file HIE.LoadFile cradle’
      In the expression:
        D.withCurrentDirectory cwd
          $ HIE.getCompilerOptions startup_file HIE.LoadFile cradle
    |
171 |                           HIE.getCompilerOptions startup_file HIE.LoadFile cradle
    |                                                  ^^^^^^^^^^^^

[20 of 31] Compiling Haskell.Debug.Adapter.State.DebugRun.Variables ( src/Haskell/Debug/Adapter/State/DebugRun/Variables.hs, dist/build/Haskell/Debug/Adapter/State/DebugRun/Variables.o, dist/build/Haskell/Debug/Adapter/State/DebugRun/Variables.dyn_o )
[21 of 31] Compiling Haskell.Debug.Adapter.State.DebugRun.StepIn ( src/Haskell/Debug/Adapter/State/DebugRun/StepIn.hs, dist/build/Haskell/Debug/Adapter/State/DebugRun/StepIn.o, dist/build/Haskell/Debug/Adapter/State/DebugRun/StepIn.dyn_o )
[22 of 31] Compiling Haskell.Debug.Adapter.State.DebugRun.StackTrace ( src/Haskell/Debug/Adapter/State/DebugRun/StackTrace.hs, dist/build/Haskell/Debug/Adapter/State/DebugRun/StackTrace.o, dist/build/Haskell/Debug/Adapter/State/DebugRun/StackTrace.dyn_o )
[23 of 31] Compiling Haskell.Debug.Adapter.State.DebugRun.Source ( src/Haskell/Debug/Adapter/State/DebugRun/Source.hs, dist/build/Haskell/Debug/Adapter/State/DebugRun/Source.o, dist/build/Haskell/Debug/Adapter/State/DebugRun/Source.dyn_o )
[24 of 31] Compiling Haskell.Debug.Adapter.State.DebugRun.Scopes ( src/Haskell/Debug/Adapter/State/DebugRun/Scopes.hs, dist/build/Haskell/Debug/Adapter/State/DebugRun/Scopes.o, dist/build/Haskell/Debug/Adapter/State/DebugRun/Scopes.dyn_o )
[25 of 31] Compiling Haskell.Debug.Adapter.State.DebugRun.Next ( src/Haskell/Debug/Adapter/State/DebugRun/Next.hs, dist/build/Haskell/Debug/Adapter/State/DebugRun/Next.o, dist/build/Haskell/Debug/Adapter/State/DebugRun/Next.dyn_o )
[26 of 31] Compiling Haskell.Debug.Adapter.State.DebugRun.Continue ( src/Haskell/Debug/Adapter/State/DebugRun/Continue.hs, dist/build/Haskell/Debug/Adapter/State/DebugRun/Continue.o, dist/build/Haskell/Debug/Adapter/State/DebugRun/Continue.dyn_o )
[27 of 31] Compiling Haskell.Debug.Adapter.State.DebugRun ( src/Haskell/Debug/Adapter/State/DebugRun.hs, dist/build/Haskell/Debug/Adapter/State/DebugRun.o, dist/build/Haskell/Debug/Adapter/State/DebugRun.dyn_o )
[29 of 31] Compiling Haskell.Debug.Adapter.Watch ( src/Haskell/Debug/Adapter/Watch.hs, dist/build/Haskell/Debug/Adapter/Watch.o, dist/build/Haskell/Debug/Adapter/Watch.dyn_o )
[30 of 31] Compiling Paths_haskell_debug_adapter ( dist/build/autogen/Paths_haskell_debug_adapter.hs, dist/build/Paths_haskell_debug_adapter.o, dist/build/Paths_haskell_debug_adapter.dyn_o )</pre>

haskellPackages.ghcide
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Converting the following .cabal files to UNIX line endings: ghcide.cabal
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.QBY8P8QnxM/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.QBY8P8QnxM/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/7fdjh3fij3a1mhn0n5jrq5aydbc33icl-ghcide-2.15.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/y5g902wydgvkh4q0yrlp9533dixhfswn-ghcide-2.15.0.0-doc/share/doc/ghcide-2.15.0.0 --with-gcc=gcc --package-db=/build/tmp.QBY8P8QnxM/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/bqjm20hrkjmrpi41mlf3iw5rqxasmivf-ncurses-6.6/lib --extra-lib-dirs=/nix/store/sbkixlys5sf8y4lkq497bpaw0knijcdk-libffi-3.8.1/lib --extra-lib-dirs=/nix/store/y9h6fxrvng2xia7a6pj77svk51zh6hh7-elfutils-0.195/lib --extra-lib-dirs=/nix/store/lxqzn2v9c86rc5v2jjsayq4zxfbwxym5-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/wv3vnclvpqlxngqvk0mh7ypz3smkyl0z-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/if35qkn93wpbvzb3g5jnd2bb0hh6lmps-ghc-9.12.5/lib
Using Parsec parser
Configuring ghcide-2.15.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    hie-bios &gt;=0.21.0 &amp;&amp; &lt;0.22
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-82fa:Distribution.Simple.Configure
</pre>
