From: "Aycan iRiCAN" <iricanaycan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixed haskellngPackages.snaplet-acid-state
Date: Wed, 01 Apr 2015 15:20:07 +0000
Message-ID: <7123.patch.d14a1f9c8c47@nixpkgs.nixlore.dev>
In-Reply-To: <7123@nixpkgs.nixlore.dev>
References: <7123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7123/commits/d14a1f9c8c47d60523ed14361525d58863fd4930
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |  7 +++++
 .../haskell-modules/snaplet-acid-state.patch  | 29 +++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/snaplet-acid-state.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 41981c5f119e..c65c3983d615 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -674,6 +674,13 @@ self: super: {
   # https://github.com/anton-k/csound-expression-dynamic/issues/1
   csound-expression-dynamic = dontHaddock super.csound-expression-dynamic;
 
+  # https://github.com/mightybyte/snaplet-acid-state/pull/16
+  snaplet-acid-state = overrideCabal super.snaplet-acid-state (drv: { 
+    jailbreak = false;
+    buildDepends = drv.buildDepends ++ [ self.transformers self.mtl ];
+    patches = [ ./snaplet-acid-state.patch ];
+  });
+
 } // {
 
   # Not on Hackage.
diff --git a/pkgs/development/haskell-modules/snaplet-acid-state.patch b/pkgs/development/haskell-modules/snaplet-acid-state.patch
new file mode 100644
index 000000000000..c55bd2e67d19
--- /dev/null
+++ b/pkgs/development/haskell-modules/snaplet-acid-state.patch
@@ -0,0 +1,29 @@
+diff -Naur snaplet-acid-state-0.2.6.1/snaplet-acid-state.cabal snaplet-acid-state-0.2.6.1-patched/snaplet-acid-state.cabal
+--- snaplet-acid-state-0.2.6.1/snaplet-acid-state.cabal	2015-04-01 17:59:02.027931618 +0300
++++ snaplet-acid-state-0.2.6.1-patched/snaplet-acid-state.cabal	2015-04-01 18:14:40.911170635 +0300
+@@ -28,8 +28,10 @@
+   build-depends:
+     acid-state                >= 0.6     && < 0.13,
+     base                      >= 4       && < 5,
+-    snap                      >= 0.6     && < 0.14,
+-    text                      >= 0.11    && < 1.3
++    snap                      >= 0.6     && < 0.14.1,
++    text                      >= 0.11    && < 1.3,
++    transformers              >= 0.3.0.0 && < 0.5,
++    mtl                       >= 2.0     && < 2.2
+ 
+   ghc-options: -Wall -fwarn-tabs -funbox-strict-fields
+                -fno-warn-orphans -fno-warn-unused-do-bind
+diff -Naur snaplet-acid-state-0.2.6.1/src/Snap/Snaplet/AcidState.hs snaplet-acid-state-0.2.6.1-patched/src/Snap/Snaplet/AcidState.hs
+--- snaplet-acid-state-0.2.6.1/src/Snap/Snaplet/AcidState.hs	2015-04-01 17:59:02.026931602 +0300
++++ snaplet-acid-state-0.2.6.1-patched/src/Snap/Snaplet/AcidState.hs	2015-04-01 17:08:09.653203679 +0300
+@@ -24,7 +24,8 @@
+   , module Data.Acid
+   ) where
+ 
+-
++import Control.Monad.IO.Class
++import Control.Monad.State.Class
+ import qualified Data.Acid as A
+ import qualified Data.Acid.Advanced as A
+ import qualified Data.Acid.Memory as AM
