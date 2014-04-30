From: "Lukas Toth" <lukas@lukastoth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.aeson: Follow convention for multiple versions
Date: Wed, 30 Apr 2014 23:50:56 +0000
Message-ID: <2459.patch.d973ba6dacfe@nixpkgs.nixlore.dev>
In-Reply-To: <2459@nixpkgs.nixlore.dev>
References: <2459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2459/commits/d973ba6dacfe5ec5bc4ed6b94e4a621046a29cf6
X-GitHub-Login: ltoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/aeson/0.7.0.3.nix       | 26 +++++++++++++++++++
 .../libraries/haskell/aeson/default.nix       | 26 -------------------
 pkgs/top-level/haskell-packages.nix           |  3 ++-
 3 files changed, 28 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/development/libraries/haskell/aeson/0.7.0.3.nix
 delete mode 100644 pkgs/development/libraries/haskell/aeson/default.nix

diff --git a/pkgs/development/libraries/haskell/aeson/0.7.0.3.nix b/pkgs/development/libraries/haskell/aeson/0.7.0.3.nix
new file mode 100644
index 000000000000..e7e351621113
--- /dev/null
+++ b/pkgs/development/libraries/haskell/aeson/0.7.0.3.nix
@@ -0,0 +1,26 @@
+{ cabal, attoparsec, blazeBuilder, deepseq, dlist, hashable, HUnit
+, mtl, QuickCheck, scientific, syb, testFramework
+, testFrameworkHunit, testFrameworkQuickcheck2, text, time
+, unorderedContainers, vector
+}:
+
+cabal.mkDerivation (self: {
+  pname = "aeson";
+  version = "0.7.0.3";
+  sha256 = "0d2mgy35q7jkg18wh0ms7i26v74nj5mffa6z80bdblihizif6100";
+  buildDepends = [
+    attoparsec blazeBuilder deepseq dlist hashable mtl scientific syb
+    text time unorderedContainers vector
+  ];
+  testDepends = [
+    attoparsec HUnit QuickCheck testFramework testFrameworkHunit
+    testFrameworkQuickcheck2 text time unorderedContainers vector
+  ];
+  meta = {
+    homepage = "https://github.com/bos/aeson";
+    description = "Fast JSON parsing and encoding";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+    maintainers = [ self.stdenv.lib.maintainers.andres ];
+  };
+})
diff --git a/pkgs/development/libraries/haskell/aeson/default.nix b/pkgs/development/libraries/haskell/aeson/default.nix
deleted file mode 100644
index e7e351621113..000000000000
--- a/pkgs/development/libraries/haskell/aeson/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ cabal, attoparsec, blazeBuilder, deepseq, dlist, hashable, HUnit
-, mtl, QuickCheck, scientific, syb, testFramework
-, testFrameworkHunit, testFrameworkQuickcheck2, text, time
-, unorderedContainers, vector
-}:
-
-cabal.mkDerivation (self: {
-  pname = "aeson";
-  version = "0.7.0.3";
-  sha256 = "0d2mgy35q7jkg18wh0ms7i26v74nj5mffa6z80bdblihizif6100";
-  buildDepends = [
-    attoparsec blazeBuilder deepseq dlist hashable mtl scientific syb
-    text time unorderedContainers vector
-  ];
-  testDepends = [
-    attoparsec HUnit QuickCheck testFramework testFrameworkHunit
-    testFrameworkQuickcheck2 text time unorderedContainers vector
-  ];
-  meta = {
-    homepage = "https://github.com/bos/aeson";
-    description = "Fast JSON parsing and encoding";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-    maintainers = [ self.stdenv.lib.maintainers.andres ];
-  };
-})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 808508c2dd6b..b531745f42c4 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -529,9 +529,10 @@ let result = let callPackage = x : y : modifyPrio (newScope result.finalReturn x
   aes = callPackage ../development/libraries/haskell/aes {};
 
   aeson_0_6_2_1 = callPackage ../development/libraries/haskell/aeson/0.6.2.1.nix {};
-  aeson = callPackage ../development/libraries/haskell/aeson {
+  aeson_0_7_0_3 = callPackage ../development/libraries/haskell/aeson/0.7.0.3.nix {
     blazeBuilder = if (pkgs.stdenv.lib.versionOlder ghc.version "7.6") then self.blazeBuilder else null;
   };
+  aeson = self.aeson_0_7_0_3;
 
   aesonPretty = callPackage ../development/libraries/haskell/aeson-pretty {};
 
