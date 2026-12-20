From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] top-level/release-haskell: clean up
Date: Sun, 20 Dec 2026 13:05:35 +0000
Message-ID: <605061.patch.5eb19a499c5f@nixpkgs.nixlore.dev>
In-Reply-To: <605061@nixpkgs.nixlore.dev>
References: <605061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605061/commits/5eb19a499c5fcb37ae0b04b601abda7bdb399c8f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc-tags seems to build fine for GHC 9.14 now.

cabal-install won't build for older GHCs, because Cabal 3.18 is
incompatible with the bundled process library.
---
 pkgs/top-level/release-haskell.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index ddbe7b1059ef..e1554308b67b 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -515,6 +515,9 @@ let
         # of core packages, it is not always reasonable to get cabal-install to
         # work with older compilers.
         compilerNames.ghc948
+        compilerNames.ghc967
+        compilerNames.ghc984
+        compilerNames.ghc9103
       ] released;
       Cabal_3_10_3_0 = lib.subtractLists [
         # time < 1.13 conflicts with time == 1.14.* || == 1.15.*
@@ -568,10 +571,7 @@ let
       ghc-lib-parser = released;
       ghc-lib-parser-ex = released;
       ghc-source-gen = released;
-      ghc-tags = lib.subtractLists [
-        # https://github.com/arybczak/ghc-tags/pull/31
-        compilerNames.ghc9142
-      ] released;
+      ghc-tags = released;
       hashable = released;
       primitive = released;
       scrod = [
