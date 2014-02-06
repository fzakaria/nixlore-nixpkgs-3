From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Fix haskell-lens-4.0 aeson dependency
Date: Thu, 06 Feb 2014 20:41:25 +0000
Message-ID: <1692.patch.f51ff82bdaa5@nixpkgs.nixlore.dev>
In-Reply-To: <1692@nixpkgs.nixlore.dev>
References: <1692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1692/commits/f51ff82bdaa59016718bcd1568ed900083e4f08e
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/lens/4.0.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/haskell/lens/4.0.nix b/pkgs/development/libraries/haskell/lens/4.0.nix
index 9046558c22d7..a4bb21f66086 100644
--- a/pkgs/development/libraries/haskell/lens/4.0.nix
+++ b/pkgs/development/libraries/haskell/lens/4.0.nix
@@ -1,4 +1,4 @@
-{ cabal, aeson, bifunctors, comonad, constraints, contravariant
+{ cabal, cpphs, aeson_0_7_0_0, bifunctors, comonad, constraints, contravariant
 , deepseq, distributive, doctest, exceptions, filepath
 , genericDeriving, hashable, hlint, HUnit, mtl, nats, parallel
 , primitive, profunctors, QuickCheck, reflection, scientific
@@ -13,10 +13,10 @@ cabal.mkDerivation (self: {
   version = "4.0";
   sha256 = "1mrpbwnj1k2my71lm0ajxsx5r44sz372gfxn78vz4182yv3bmla1";
   buildDepends = [
-    aeson bifunctors comonad constraints contravariant distributive
-    exceptions filepath hashable mtl parallel primitive profunctors
-    reflection scientific semigroupoids semigroups split tagged text
-    transformers transformersCompat unorderedContainers utf8String
+    aeson_0_7_0_0 bifunctors comonad constraints contravariant cpphs
+    distributive exceptions filepath hashable mtl parallel primitive
+    profunctors reflection scientific semigroupoids semigroups split tagged
+    text transformers transformersCompat unorderedContainers utf8String
     vector void zlib
   ];
   testDepends = [
