From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] haskell.compiler.ghc9123: drop
Date: Sat, 21 Nov 2026 12:31:52 +0000
Message-ID: <591265.patch.3bc260ae7748@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/3bc260ae7748bfea5895b1afa56be4ab31f8d4d7
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/9.12.3.nix     |  4 ----
 .../compilers/ghc/common-hadrian.nix          | 20 -------------------
 pkgs/top-level/haskell-packages.nix           | 13 ------------
 3 files changed, 37 deletions(-)
 delete mode 100644 pkgs/development/compilers/ghc/9.12.3.nix

diff --git a/pkgs/development/compilers/ghc/9.12.3.nix b/pkgs/development/compilers/ghc/9.12.3.nix
deleted file mode 100644
index 87301e687994..000000000000
--- a/pkgs/development/compilers/ghc/9.12.3.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./common-hadrian.nix {
-  version = "9.12.3";
-  sha256 = "209023906ce460e5288c9844b728a7f704868269489dc724ed097da550f6e869";
-}
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 6b41f92fd289..d1a2fb09948d 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -280,14 +280,6 @@
           hash = "sha256-Vr5wkiSE1S5e+cJ8pWUvG9KFpxtmvQ8wAy08ElGNp5E=";
         })
       ]
-      # Fix subword division regression in 9.12.3 https://gitlab.haskell.org/ghc/ghc/-/merge_requests/15264
-      ++ lib.optionals (version == "9.12.3") [
-        (fetchpatch {
-          name = "ghc-9.12.3-fix-subword-division.patch";
-          url = "https://gitlab.haskell.org/ghc/ghc/-/commit/65370007e2d9f1976fbcfbb514917fb111117148.patch";
-          hash = "sha256-GMnD0StBTRynl2Lels1L0u1bo7HscLGPUAv+rTJ98QQ=";
-        })
-      ]
       # Fixes stack overrun in rts which crashes an process whenever
       # freeHaskellFunPtr is called with nixpkgs' hardening flags.
       # https://gitlab.haskell.org/ghc/ghc/-/issues/25485 krank:ignore-line
@@ -322,18 +314,6 @@
         ./ghc-9.6-or-later-docs-sphinx-9.patch
       ]
 
-      # Fixes rts/Types.h missing from the install when targeting javascript
-      # See https://gitlab.haskell.org/ghc/ghc/-/merge_requests/15740, krank:ignore-line
-      # https://gitlab.haskell.org/ghc/ghc/-/issues/27033. krank:ignore-line
-      ++ lib.optionals (version == "9.12.3") [
-        (fetchpatch {
-          name = "ghc-9.12.3-ghcjs-install-rts-types.h.patch";
-          url = "https://gitlab.haskell.org/ghc/ghc/-/commit/5b1be555be4f0989d78c274991c5046d7ac6d25e.patch";
-          hash = "sha256-pv4NDyQ6FlZgmTYZ4Ghis4qggt7nCDMhqGaFxTxVPac=";
-          includes = [ "rts/rts.cabal" ];
-        })
-      ]
-
       # Enable GHCi on LoongArch64 (not in upstream's hardcoded platform list)
       ++ lib.optionals stdenv.targetPlatform.isLoongArch64 [
         (
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 77a2dc59bf2f..2fc902cb4a43 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -173,14 +173,6 @@ in
         inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
         inherit buildTargetLlvmPackages llvmPackages;
       };
-      ghc9123 = callPackage ../development/compilers/ghc/9.12.3.nix {
-        bootPkgs =
-          # No suitable bindist packaged yet
-          bb.packages.ghc9103;
-        inherit (buildPackages.python3Packages) sphinx;
-        inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
-        inherit buildTargetLlvmPackages llvmPackages;
-      };
       ghc9124 = callPackage ../development/compilers/ghc/9.12.4.nix {
         bootPkgs =
           # No suitable bindist packaged yet
@@ -294,11 +286,6 @@ in
         ghc = bh.compiler.ghc9103;
         compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.10.x.nix { };
       };
-      ghc9123 = callPackage ../development/haskell-modules {
-        buildHaskellPackages = bh.packages.ghc9123;
-        ghc = bh.compiler.ghc9123;
-        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.12.x.nix { };
-      };
       ghc9124 = callPackage ../development/haskell-modules {
         buildHaskellPackages = bh.packages.ghc9124;
         ghc = bh.compiler.ghc9124;
