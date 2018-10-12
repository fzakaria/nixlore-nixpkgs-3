From: "chessai" <chessai1996@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix Glob not existing
Date: Fri, 12 Oct 2018 15:14:17 +0000
Message-ID: <48275.patch.85f2b26a3f24@nixpkgs.nixlore.dev>
In-Reply-To: <48275@nixpkgs.nixlore.dev>
References: <48275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48275/commits/85f2b26a3f24e280d728419123d52c21e39b892e
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix | 2 +-
 pkgs/development/haskell-modules/hackage-packages.nix        | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
index 041227059cde..046c6c579797 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
@@ -49,7 +49,7 @@ self: super: {
   contravariant = self.contravariant_1_5;
   control-monad-free = markBrokenVersion "0.6.1" super.control-monad-free;
   free = self.free_5_1;
-  Glob = self.Glob_0_9_3;
+  Glob = super.Glob;
   haddock-library = markBroken super.haddock-library;
   hslogger = self.hslogger_1_2_12;
   hspec = self.hspec_2_5_8;
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 08743ce4b5ba..8406219a34f2 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -6606,7 +6606,7 @@ self: {
        description = "Globbing library";
        license = stdenv.lib.licenses.bsd3;
      }) {};
-
+  
   "GlomeTrace" = callPackage
     ({ mkDerivation, array, base, GlomeVec }:
      mkDerivation {
