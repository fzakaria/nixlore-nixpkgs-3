From: "Lukas Toth" <lukas@lukastoth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskellPackages.threepennyGui: Fix by requiring aeson-0.6.2.1
Date: Wed, 30 Apr 2014 23:50:55 +0000
Message-ID: <2459.patch.f6b23d2c4bcd@nixpkgs.nixlore.dev>
In-Reply-To: <2459@nixpkgs.nixlore.dev>
References: <2459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2459/commits/f6b23d2c4bcd1dca8bc42a636b978d01bd6cecd7
X-GitHub-Login: ltoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package did not build for me, as the cabal file has a
build-depends: aeson == 0.6.*.  I tried adding jailbreak = true
to the nix expression, but it looks like the old(er) version of
aeson is in fact required, so I added a nix expression for it
and changed threepennyGui to depend on that specific version
---
 .../libraries/haskell/aeson/0.6.2.1.nix       | 24 +++++++++++++++++++
 .../haskell/threepenny-gui/default.nix        |  4 ++--
 pkgs/top-level/haskell-packages.nix           |  1 +
 3 files changed, 27 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/haskell/aeson/0.6.2.1.nix

diff --git a/pkgs/development/libraries/haskell/aeson/0.6.2.1.nix b/pkgs/development/libraries/haskell/aeson/0.6.2.1.nix
new file mode 100644
index 000000000000..806d52096e19
--- /dev/null
+++ b/pkgs/development/libraries/haskell/aeson/0.6.2.1.nix
@@ -0,0 +1,24 @@
+{ cabal, attoparsec, blazeBuilder, deepseq, dlist, hashable, mtl
+, QuickCheck, syb, testFramework, testFrameworkQuickcheck2, text
+, time, unorderedContainers, vector
+}:
+
+cabal.mkDerivation (self: {
+  pname = "aeson";
+  version = "0.6.2.1";
+  sha256 = "00fa13qr38s4c0fwfvpks3x3sb21kh71cv1v0x2zqg0adnaydknb";
+  buildDepends = [
+    attoparsec blazeBuilder deepseq dlist hashable mtl syb text time
+    unorderedContainers vector
+  ];
+  testDepends = [
+    attoparsec QuickCheck testFramework testFrameworkQuickcheck2 text
+    time unorderedContainers vector
+  ];
+  meta = {
+    homepage = "https://github.com/bos/aeson";
+    description = "Fast JSON parsing and encoding";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/development/libraries/haskell/threepenny-gui/default.nix b/pkgs/development/libraries/haskell/threepenny-gui/default.nix
index 1855f4938120..27043f9c5fa0 100644
--- a/pkgs/development/libraries/haskell/threepenny-gui/default.nix
+++ b/pkgs/development/libraries/haskell/threepenny-gui/default.nix
@@ -1,4 +1,4 @@
-{ cabal, aeson, attoparsecEnumerator, dataDefault, deepseq
+{ cabal, aeson_0_6_2_1, attoparsecEnumerator, dataDefault, deepseq
 , filepath, hashable, MonadCatchIOTransformers, network, safe
 , snapCore, snapServer, stm, text, time, transformers
 , unorderedContainers, utf8String, vault, websockets
@@ -12,7 +12,7 @@ cabal.mkDerivation (self: {
   isLibrary = true;
   isExecutable = true;
   buildDepends = [
-    aeson attoparsecEnumerator dataDefault deepseq filepath hashable
+    aeson_0_6_2_1 attoparsecEnumerator dataDefault deepseq filepath hashable
     MonadCatchIOTransformers network safe snapCore snapServer stm text
     time transformers unorderedContainers utf8String vault websockets
     websocketsSnap
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index dd7510e4c3fa..808508c2dd6b 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -528,6 +528,7 @@ let result = let callPackage = x : y : modifyPrio (newScope result.finalReturn x
 
   aes = callPackage ../development/libraries/haskell/aes {};
 
+  aeson_0_6_2_1 = callPackage ../development/libraries/haskell/aeson/0.6.2.1.nix {};
   aeson = callPackage ../development/libraries/haskell/aeson {
     blazeBuilder = if (pkgs.stdenv.lib.versionOlder ghc.version "7.6") then self.blazeBuilder else null;
   };
