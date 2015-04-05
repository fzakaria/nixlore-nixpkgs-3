From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellng.Agda: fix cpphs bounds
Date: Sun, 05 Apr 2015 01:59:01 +0000
Message-ID: <7172.patch.8b9b41c44b37@nixpkgs.nixlore.dev>
In-Reply-To: <7172@nixpkgs.nixlore.dev>
References: <7172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7172/commits/8b9b41c44b37bb937e40baa8ddfd4ad608c1b72d
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/agda-bump-cpphs.patch           | 13 +++++++++++++
 .../haskell-modules/configuration-common.nix        |  4 +++-
 2 files changed, 16 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/haskell-modules/agda-bump-cpphs.patch

diff --git a/pkgs/development/haskell-modules/agda-bump-cpphs.patch b/pkgs/development/haskell-modules/agda-bump-cpphs.patch
new file mode 100644
index 000000000000..95b784a8e244
--- /dev/null
+++ b/pkgs/development/haskell-modules/agda-bump-cpphs.patch
@@ -0,0 +1,13 @@
+diff --git a/Agda.cabal b/Agda.cabal
+index 56c6023..72300d5 100644
+--- a/Agda.cabal
++++ b/Agda.cabal
+@@ -408,7 +408,7 @@ library
+                     -fwarn-warnings-deprecations
+ 
+   if flag(cpphs)
+-    build-tools: cpphs >= 1.18.6 && < 1.19
++    build-tools: cpphs >= 1.19 && < 1.20
+     ghc-options: -pgmPcpphs -optP--cpp
+ 
+   -- The Cabal-generated module Paths_Agda triggers a warning under
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0601ebdb5c41..daba3b498f59 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -116,7 +116,6 @@ self: super: {
   network-uri = dontCheck super.network-uri;
 
   # The Haddock phase fails for one reason or another.
-  Agda = dontHaddock super.Agda;
   attoparsec-conduit = dontHaddock super.attoparsec-conduit;
   blaze-builder-conduit = dontHaddock super.blaze-builder-conduit;
   bytestring-progress = dontHaddock super.bytestring-progress;
@@ -715,6 +714,9 @@ self: super: {
     '';
   });
 
+  # Bump upper bound on cpphs
+  Agda = dontHaddock (appendPatch super.Agda ./agda-bump-cpphs.patch);
+
 } // {
 
   # Not on Hackage.
