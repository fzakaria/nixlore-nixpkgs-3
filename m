From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell: add a ghcDefault pkgset, pointing to current default
Date: Fri, 21 Apr 2017 00:12:59 +0000
Message-ID: <25070.patch.ed18d4d3dc2e@nixpkgs.nixlore.dev>
In-Reply-To: <25070@nixpkgs.nixlore.dev>
References: <25070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25070/commits/ed18d4d3dc2e28365618fad58dac7186856b600a
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slightly more semantic.
---
 pkgs/top-level/all-packages.nix     | 2 +-
 pkgs/top-level/haskell-packages.nix | 4 +++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c32be2c6d8dd..39b5a0c0dc93 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5235,7 +5235,7 @@ with pkgs;
 
   haskell = callPackage ./haskell-packages.nix { };
 
-  haskellPackages = haskell.packages.ghc802.override {
+  haskellPackages = haskell.packages.ghcDefault.override {
     overrides = config.haskellPackageOverrides or (self: super: {});
   };
 
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 2f21d2a5d74a..b50caf077632 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -108,7 +108,7 @@ in rec {
 
   };
 
-  packages = {
+  packages = rec {
 
     # Support for this compiler is broken, because it can't deal with directory-based package databases.
     # ghc6104 = callPackage ../development/haskell-modules { ghc = compiler.ghc6104; };
@@ -160,6 +160,8 @@ in rec {
       ghc = compiler.ghcHEAD;
       compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-head.nix { };
     };
+    # the packageset for the current default compiler
+    ghcDefault = ghc802;
     # TODO Support for multiple variants here
     ghcCross = callPackage ../development/haskell-modules {
       ghc = compiler.ghcHEAD.crossCompiler;
