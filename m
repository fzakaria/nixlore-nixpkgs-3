From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross Compiling Haskell to Windows
Date: Sun, 17 Mar 2019 00:02:11 +0000
Message-ID: <36200.c473602859@nixpkgs.nixlore.dev>
In-Reply-To: <36200@nixpkgs.nixlore.dev>
References: <36200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36200#issuecomment-473602859
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch, I can actually build the GHC `minwW64`-targeting GHC:
```diff
diff --git a/pkgs/development/compilers/ghc/8.6.4.nix b/pkgs/development/compilers/ghc/8.6.4.nix
index 140cea22442..b0dacae5e2a 100644
--- a/pkgs/development/compilers/ghc/8.6.4.nix
+++ b/pkgs/development/compilers/ghc/8.6.4.nix
@@ -31,7 +31,11 @@
 
 , # What flavour to build. An empty string indicates no
   # specific flavour and falls back to ghc default values.
-  ghcFlavour ? stdenv.lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) "perf-cross"
+  ghcFlavour ?
+    stdenv.lib.optionalString
+      (stdenv.targetPlatform != stdenv.hostPlatform)
+      (if stdenv.targetPlatform.isWindows then "perf-cross-ncg" else "perf-cross")
+
 }:
 
 assert !enableIntegerSimple -> gmp != null;
```

Not sure how good it is, though. I can build `hello`, but can’t run it immediately :
```
~/build/nixpkgs $ WINEPREFIX=~/.wine64 wine64 $(nix-build  -A pkgsCross.mingwW64.haskell.packages.ghc864.hello)/bin/hello.exe
0009:err:module:import_dll Library libffi-6.dll (which is needed by L"Z:\\nix\\store\\ngick88q873hgdjzml0arb7nylycdwb8-hello-1.0.0.2-x86_64-pc-mingw32\\bin\\hello.exe") not found
0009:err:module:attach_dlls Importing dlls for L"Z:\\nix\\store\\ngick88q873hgdjzml0arb7nylycdwb8-hello-1.0.0.2-x86_64-pc-mingw32\\bin\\hello.exe" failed, status c0000135
```

But packages that invoke haddock fail to build:
```
~/build/nixpkgs $ nix-build  -A pkgsCross.mingwW64.haskell.packages.ghc864.generics-sop
…
Building library for sop-core-0.4.0.0..
[1 of 8] Compiling Data.SOP.BasicFunctors ( src/Data/SOP/BasicFunctors.hs, dist/build/Data/SOP/BasicFunctors.o )
[2 of 8] Compiling Data.SOP.Constraint ( src/Data/SOP/Constraint.hs, dist/build/Data/SOP/Constraint.o )
[3 of 8] Compiling Data.SOP.Classes ( src/Data/SOP/Classes.hs, dist/build/Data/SOP/Classes.o )
[4 of 8] Compiling Data.SOP.Sing    ( src/Data/SOP/Sing.hs, dist/build/Data/SOP/Sing.o )
[5 of 8] Compiling Data.SOP.NP      ( src/Data/SOP/NP.hs, dist/build/Data/SOP/NP.o )
[6 of 8] Compiling Data.SOP.NS      ( src/Data/SOP/NS.hs, dist/build/Data/SOP/NS.o )
[7 of 8] Compiling Data.SOP.Dict    ( src/Data/SOP/Dict.hs, dist/build/Data/SOP/Dict.o )
[8 of 8] Compiling Data.SOP         ( src/Data/SOP.hs, dist/build/Data/SOP.o )
[1 of 8] Compiling Data.SOP.BasicFunctors ( src/Data/SOP/BasicFunctors.hs, dist/build/Data/SOP/BasicFunctors.p_o )
[2 of 8] Compiling Data.SOP.Constraint ( src/Data/SOP/Constraint.hs, dist/build/Data/SOP/Constraint.p_o )
[3 of 8] Compiling Data.SOP.Classes ( src/Data/SOP/Classes.hs, dist/build/Data/SOP/Classes.p_o )
[4 of 8] Compiling Data.SOP.Sing    ( src/Data/SOP/Sing.hs, dist/build/Data/SOP/Sing.p_o )
[5 of 8] Compiling Data.SOP.NP      ( src/Data/SOP/NP.hs, dist/build/Data/SOP/NP.p_o )
[6 of 8] Compiling Data.SOP.NS      ( src/Data/SOP/NS.hs, dist/build/Data/SOP/NS.p_o )
[7 of 8] Compiling Data.SOP.Dict    ( src/Data/SOP/Dict.hs, dist/build/Data/SOP/Dict.p_o )
[8 of 8] Compiling Data.SOP         ( src/Data/SOP.hs, dist/build/Data/SOP.p_o )
haddockPhase
Preprocessing library for sop-core-0.4.0.0..
Running Haddock on library for sop-core-0.4.0.0..
Warning: The documentation for the following packages are not installed. No
links will be generated to these packages: array-0.5.3.0, base-4.12.0.0,
deepseq-1.4.4.0, ghc-prim-0.5.3, integer-gmp-1.0.2.0
Warning: --source-* options are ignored when --hyperlinked-source is enabled.
Haddock coverage:
Bad interface file: /nix/store/3v69m9hlakn5iiz2jv5zm8hdxyx4d0pi-x86_64-pc-mingw32-ghc-8.6.4/lib/x86_64-pc-mingw32-ghc-8.6.4/base-4.12.0.0/GHC/Base.hi
    haddock: panic! (the 'impossible' happened)
  (GHC version 8.6.4 for x86_64-unknown-linux):
        getSymtabName:unknown known-key unique

2386560102
(9, 1126)
Call stack:
    CallStack (from HasCallStack):
      callStackDoc, called at compiler/utils/Outputable.hs:1160:37 in ghc:Outputable
      pprPanic, called at compiler/iface/BinIface.hs:379:34 in ghc:BinIface

Please report this as a GHC bug:  http://www.haskell.org/ghc/reportabug

builder for '/nix/store/bgz26jbkwzymfhlnyzbip3mcrzasd6jv-sop-core-0.4.0.0-x86_64-pc-mingw32.drv' failed with exit code 1
error: build of '/nix/store/bgz26jbkwzymfhlnyzbip3mcrzasd6jv-sop-core-0.4.0.0-x86_64-pc-mingw32.drv' on 'ssh://nix@nomeata.de' failed: builder for '/nix/store/bgz26jbkwzymfhlnyzbip3mcrzasd6jv-sop-core-0.4.0.0-x86_64-pc-mingw32.drv' failed with exit code 1
builder for '/nix/store/bgz26jbkwzymfhlnyzbip3mcrzasd6jv-sop-core-0.4.0.0-x86_64-pc-mingw32.drv' failed with exit code 1
cannot build derivation '/nix/store/8zpf673zprrjgicm07yhxs8w9m1zq4z2-generics-sop-0.4.0.1-x86_64-pc-mingw32.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8zpf673zprrjgicm07yhxs8w9m1zq4z2-generics-sop-0.4.0.1-x86_64-pc-mingw32.drv' failed
```
