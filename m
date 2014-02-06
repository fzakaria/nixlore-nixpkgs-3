From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix haskell-linear-1.6 lens dependency
Date: Thu, 06 Feb 2014 20:41:26 +0000
Message-ID: <1692.patch.6ffefb0691c7@nixpkgs.nixlore.dev>
In-Reply-To: <1692@nixpkgs.nixlore.dev>
References: <1692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1692/commits/6ffefb0691c7b1978246b26d849f512bbf0ae31b
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/linear/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/haskell/linear/default.nix b/pkgs/development/libraries/haskell/linear/default.nix
index a0d1e67ee6f3..8db47ccbe0ac 100644
--- a/pkgs/development/libraries/haskell/linear/default.nix
+++ b/pkgs/development/libraries/haskell/linear/default.nix
@@ -1,5 +1,5 @@
 { cabal, adjunctions, binary, distributive, doctest, filepath
-, hashable, HUnit, lens, reflection, semigroupoids, semigroups
+, hashable, HUnit, lens_4_0, reflection, semigroupoids, semigroups
 , simpleReflect, tagged, testFramework, testFrameworkHunit
 , transformers, unorderedContainers, vector, void
 }:
@@ -9,14 +9,15 @@ cabal.mkDerivation (self: {
   version = "1.6";
   sha256 = "1aka0da4mwv9cdj76armlava0d4c5f8s2pv10fk6b5glyb0c1a7x";
   buildDepends = [
-    adjunctions binary distributive hashable lens reflection
+    adjunctions binary distributive hashable lens_4_0 reflection
     semigroupoids semigroups tagged transformers unorderedContainers
     vector void
   ];
   testDepends = [
-    binary doctest filepath HUnit lens simpleReflect testFramework
+    binary doctest filepath HUnit lens_4_0 simpleReflect testFramework
     testFrameworkHunit
   ];
+  doCheck = false;
   meta = {
     homepage = "http://github.com/ekmett/linear/";
     description = "Linear Algebra";
