From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Mon, 27 Apr 2020 21:14:49 +0000
Message-ID: <66277.c620238562@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-620238562
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`separateDebugInfo = true;` do not give interesting results.

```
λ paddle nixpkgs → λ git haskell-updates* → git diff
diff --git a/pkgs/development/compilers/ghc/8.8.3.nix b/pkgs/development/compilers/ghc/8.8.3.nix
index 30cbb87cce2..04617cdc632 100644
--- a/pkgs/development/compilers/ghc/8.8.3.nix
+++ b/pkgs/development/compilers/ghc/8.8.3.nix
@@ -37,7 +37,9 @@
 
 , # Whether to disable the large address space allocator
   # necessary fix for iOS: https://www.reddit.com/r/haskell/comments/4ttdz1/building_an_osxi386_to_iosarm64_cross_compiler/d5qvd67/
-  disableLargeAddressSpace ? stdenv.targetPlatform.isDarwin && stdenv.targetPlatform.isAarch64
+  disableLargeAddressSpace ? stdenv.targetPlatform.isDarwin && stdenv.targetPlatform.isAarch64,
+
+  separateDebugInfo ? false
 }:
 
 assert !enableIntegerSimple -> gmp != null;
@@ -99,6 +101,7 @@ stdenv.mkDerivation (rec {
   };
 
   enableParallelBuilding = true;
+  inherit separateDebugInfo;
 
   outputs = [ "out" "doc" ];
 
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index ae985f8b75d..eba3e334a38 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -67,6 +67,7 @@ in {
       inherit (buildPackages.python3Packages) sphinx;
       buildLlvmPackages = buildPackages.llvmPackages_7;
       llvmPackages = pkgs.llvmPackages_7;
+      separateDebugInfo = true;
     };
     ghc8101 = callPackage ../development/compilers/ghc/8.10.1.nix {
       bootPkgs = packages.ghc865Binary;
λ paddle nixpkgs → λ git haskell-updates* → nix repl
Welcome to Nix version 2.3.4. Type :? for help.

nix-repl> :l ./
Added 11813 variables.

nix-repl> :b ghc

this derivation produced the following outputs:
  debug -> /nix/store/wjcmbii4zzzvp8mand2znghzbnnq3zg1-ghc-8.8.3-debug
  doc -> /nix/store/qclzhk2ya1vih68kl5g2drypa63ypyx3-ghc-8.8.3-doc
  out -> /nix/store/ij5h6x92098jcq3wlxidsnrr543rfwj1-ghc-8.8.3

nix-repl> 

λ paddle nixpkgs → λ git haskell-updates* → du -sh /nix/store/wjcmbii4zzzvp8mand2znghzbnnq3zg1-ghc-8.8.3-debug
59M	/nix/store/wjcmbii4zzzvp8mand2znghzbnnq3zg1-ghc-8.8.3-debug
λ paddle nixpkgs → λ git haskell-updates* → du -sh /nix/store/qclzhk2ya1vih68kl5g2drypa63ypyx3-ghc-8.8.3-doc
274M	/nix/store/qclzhk2ya1vih68kl5g2drypa63ypyx3-ghc-8.8.3-doc
λ paddle nixpkgs → λ git haskell-updates* → du -sh /nix/store/ij5h6x92098jcq3wlxidsnrr543rfwj1-ghc-8.8.3
1.9G	/nix/store/ij5h6x92098jcq3wlxidsnrr543rfwj1-ghc-8.8.3
```
