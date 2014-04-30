From: "Lukas Toth" <lukas@lukastoth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages.threepennyGui: Specify aeson version in haskell-packages.nix
Date: Wed, 30 Apr 2014 23:50:57 +0000
Message-ID: <2459.patch.8b545201a1b4@nixpkgs.nixlore.dev>
In-Reply-To: <2459@nixpkgs.nixlore.dev>
References: <2459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2459/commits/8b545201a1b4d8a4f5a7c9439e62863430dc2970
X-GitHub-Login: ltoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...as an override, rather than in threepenny-gui/default.nix.
---
 pkgs/development/libraries/haskell/threepenny-gui/default.nix | 4 ++--
 pkgs/top-level/haskell-packages.nix                           | 4 +++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/haskell/threepenny-gui/default.nix b/pkgs/development/libraries/haskell/threepenny-gui/default.nix
index 27043f9c5fa0..1855f4938120 100644
--- a/pkgs/development/libraries/haskell/threepenny-gui/default.nix
+++ b/pkgs/development/libraries/haskell/threepenny-gui/default.nix
@@ -1,4 +1,4 @@
-{ cabal, aeson_0_6_2_1, attoparsecEnumerator, dataDefault, deepseq
+{ cabal, aeson, attoparsecEnumerator, dataDefault, deepseq
 , filepath, hashable, MonadCatchIOTransformers, network, safe
 , snapCore, snapServer, stm, text, time, transformers
 , unorderedContainers, utf8String, vault, websockets
@@ -12,7 +12,7 @@ cabal.mkDerivation (self: {
   isLibrary = true;
   isExecutable = true;
   buildDepends = [
-    aeson_0_6_2_1 attoparsecEnumerator dataDefault deepseq filepath hashable
+    aeson attoparsecEnumerator dataDefault deepseq filepath hashable
     MonadCatchIOTransformers network safe snapCore snapServer stm text
     time transformers unorderedContainers utf8String vault websockets
     websocketsSnap
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index b531745f42c4..6ca9f9236dc2 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -2569,7 +2569,9 @@ let result = let callPackage = x : y : modifyPrio (newScope result.finalReturn x
 
   thyme = callPackage ../development/libraries/haskell/thyme {};
 
-  threepennyGui = callPackage ../development/libraries/haskell/threepenny-gui {};
+  threepennyGui = callPackage ../development/libraries/haskell/threepenny-gui {
+    aeson = self.aeson_0_6_2_1;
+  };
 
   time_1_1_2_4 = callPackage ../development/libraries/haskell/time/1.1.2.4.nix {};
   time_1_4_2 = callPackage ../development/libraries/haskell/time/1.4.2.nix {};
