From: "Ryan Desfosses" <ryan@desfo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell-lens: update to version 4.9.1
Date: Sat, 18 Apr 2015 21:11:59 +0000
Message-ID: <7453.patch.26d1651f52bb@nixpkgs.nixlore.dev>
In-Reply-To: <7453@nixpkgs.nixlore.dev>
References: <7453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7453/commits/26d1651f52bb57801f89c90fd4455283481b7b5d
X-GitHub-Login: rdesfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/haskell/lens/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/haskell/lens/default.nix b/pkgs/development/libraries/haskell/lens/default.nix
index f82368422e4a..83f2e145a204 100644
--- a/pkgs/development/libraries/haskell/lens/default.nix
+++ b/pkgs/development/libraries/haskell/lens/default.nix
@@ -2,26 +2,26 @@
 
 { cabal, bifunctors, comonad, contravariant, deepseq, distributive
 , doctest, exceptions, filepath, free, genericDeriving, hashable
-, hlint, HUnit, mtl, nats, parallel, primitive, profunctors
+, hlint, HUnit, kanExtensions, mtl, nats, parallel, profunctors
 , QuickCheck, reflection, semigroupoids, semigroups, simpleReflect
-, split, tagged, testFramework, testFrameworkHunit
+, tagged, testFramework, testFrameworkHunit
 , testFrameworkQuickcheck2, testFrameworkTh, text, transformers
 , transformersCompat, unorderedContainers, vector, void
 }:
 
 cabal.mkDerivation (self: {
   pname = "lens";
-  version = "4.6.0.1";
-  sha256 = "099hhkca39zxfj9xavd2rafzgm2r4nm8clngcsgcrn1qsy8knvz2";
+  version = "4.9.1";
+  sha256 = "1ic8zvwl1cz9qppwqp713r7savvnqij0gclpdgxmnnh67l962170";
   buildDepends = [
     bifunctors comonad contravariant distributive exceptions filepath
-    free hashable mtl parallel primitive profunctors reflection
-    semigroupoids semigroups split tagged text transformers
+    free hashable kanExtensions mtl parallel profunctors reflection
+    semigroupoids semigroups tagged text transformers
     transformersCompat unorderedContainers vector void
   ];
   testDepends = [
     deepseq doctest filepath genericDeriving hlint HUnit mtl nats
-    parallel QuickCheck semigroups simpleReflect split testFramework
+    parallel QuickCheck semigroups simpleReflect testFramework
     testFrameworkHunit testFrameworkQuickcheck2 testFrameworkTh text
     transformers unorderedContainers vector
   ];
