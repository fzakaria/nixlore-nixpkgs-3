From: "Jacob Mitchell" <jacob.mitchell@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] haskell-modules: refactor package set
Date: Fri, 23 Jun 2017 16:29:17 +0000
Message-ID: <26793.patch.9cf5b9037439@nixpkgs.nixlore.dev>
In-Reply-To: <26793@nixpkgs.nixlore.dev>
References: <26793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26793/commits/9cf5b90374395d61357b89327a92eebcf0f8476c
X-GitHub-Login: hirnpfirsich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is effectively a no-op to nixpkgs. However, it gives users
the flexibility to create and maintain their own package sets per
project, while benefiting from nix's Haskell configurations.

I would make immediate use of this change in stack2nix, a project that
generates nix expressions for all the dependencies of a given Haskell
project. @domenkozar is familiar with the motivations and helped
refine this change

(cherry picked from commit ed6ecacf6430e4331b2b56a4324c2e6d349bd30b)
Reason: enable faster builds for current users of the stack2nix
project.
---
 pkgs/development/haskell-modules/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index 8090732ddee6..8e7d19e089fd 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -2,6 +2,7 @@
 , compilerConfig ? (self: super: {})
 , packageSetConfig ? (self: super: {})
 , overrides ? (self: super: {})
+, initialPackages ? import ./hackage-packages.nix
 }:
 
 let
@@ -10,7 +11,7 @@ let
   inherit (import ./lib.nix { inherit pkgs; }) overrideCabal makePackageSet;
 
   haskellPackages = makePackageSet {
-    package-set = import ./hackage-packages.nix;
+    package-set = initialPackages;
     inherit ghc;
   };
 
