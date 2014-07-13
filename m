From: "Cray Elliott" <MP2E@archlinux.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update SBV to v3.1
Date: Sun, 13 Jul 2014 00:24:00 +0000
Message-ID: <3258.patch.69901813cf40@nixpkgs.nixlore.dev>
In-Reply-To: <3258@nixpkgs.nixlore.dev>
References: <3258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3258/commits/69901813cf407575d20dc4cf526bb8e855739f47
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/sbv/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/haskell/sbv/default.nix b/pkgs/development/libraries/haskell/sbv/default.nix
index a4450bdc8924..abb65ebb9d23 100644
--- a/pkgs/development/libraries/haskell/sbv/default.nix
+++ b/pkgs/development/libraries/haskell/sbv/default.nix
@@ -1,13 +1,15 @@
-{ cabal, deepseq, filepath, HUnit, mtl, QuickCheck, random, syb }:
+{ cabal, async, deepseq, filepath, HUnit, mtl, QuickCheck, random
+, syb
+}:
 
 cabal.mkDerivation (self: {
   pname = "sbv";
-  version = "3.0";
-  sha256 = "16k9f0x4amg7mm8ib22nyk1rngrbf9311gl2m15hbdq49jp8ik9i";
+  version = "3.1";
+  sha256 = "19rn5ynqqjz0zw7gcb0y4clzxxnmq56a2qx369mz283455l86h5j";
   isLibrary = true;
   isExecutable = true;
   buildDepends = [
-    deepseq filepath HUnit mtl QuickCheck random syb
+    async deepseq filepath HUnit mtl QuickCheck random syb
   ];
   testDepends = [ filepath HUnit syb ];
   meta = {
