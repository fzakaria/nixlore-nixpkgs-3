From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] Temporarily Revert "haskell-split: drop obsolete version 0.1.4.3".
Date: Sun, 09 Sep 2012 05:27:47 +0000
Message-ID: <126.patch.9825e1d4c66d@nixpkgs.nixlore.dev>
In-Reply-To: <126@nixpkgs.nixlore.dev>
References: <126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126/commits/9825e1d4c66df3d4abbda874f39f0fe6a00b90a6
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This temporarily reverts commit d9f3317942fbea79ed0643ef1f2b28ddb0df9098 in
order to get diagrams-cairo to build successfully for people to review.

Please DO NOT cherry-pick this commit or merge it.
---
 .../development/libraries/haskell/split/0.1.4.3.nix | 13 +++++++++++++
 pkgs/development/libraries/haskell/split/0.2.nix    | 13 +++++++++++++
 .../development/libraries/haskell/split/default.nix | 13 -------------
 pkgs/top-level/haskell-packages.nix                 |  4 +++-
 4 files changed, 29 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/development/libraries/haskell/split/0.1.4.3.nix
 create mode 100644 pkgs/development/libraries/haskell/split/0.2.nix
 delete mode 100644 pkgs/development/libraries/haskell/split/default.nix

diff --git a/pkgs/development/libraries/haskell/split/0.1.4.3.nix b/pkgs/development/libraries/haskell/split/0.1.4.3.nix
new file mode 100644
index 000000000000..ad0df5c2cb02
--- /dev/null
+++ b/pkgs/development/libraries/haskell/split/0.1.4.3.nix
@@ -0,0 +1,13 @@
+{ cabal }:
+
+cabal.mkDerivation (self: {
+  pname = "split";
+  version = "0.1.4.3";
+  sha256 = "1i9vmb0zvmhqj6qcbnsapsk9lhsyzznz336c8s7v4sz20s99hsby";
+  meta = {
+    homepage = "http://code.haskell.org/~byorgey/code/split";
+    description = "Combinator library for splitting lists";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/development/libraries/haskell/split/0.2.nix b/pkgs/development/libraries/haskell/split/0.2.nix
new file mode 100644
index 000000000000..42d33d10a066
--- /dev/null
+++ b/pkgs/development/libraries/haskell/split/0.2.nix
@@ -0,0 +1,13 @@
+{ cabal }:
+
+cabal.mkDerivation (self: {
+  pname = "split";
+  version = "0.2.0.0";
+  sha256 = "1gk0nx6bw5j9gxaa6ki70wqszbllz7c1ccfnwg49fl3qfabg1i7c";
+  meta = {
+    description = "Combinator library for splitting lists";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+    maintainers = [ self.stdenv.lib.maintainers.andres ];
+  };
+})
diff --git a/pkgs/development/libraries/haskell/split/default.nix b/pkgs/development/libraries/haskell/split/default.nix
deleted file mode 100644
index 42d33d10a066..000000000000
--- a/pkgs/development/libraries/haskell/split/default.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ cabal }:
-
-cabal.mkDerivation (self: {
-  pname = "split";
-  version = "0.2.0.0";
-  sha256 = "1gk0nx6bw5j9gxaa6ki70wqszbllz7c1ccfnwg49fl3qfabg1i7c";
-  meta = {
-    description = "Combinator library for splitting lists";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-    maintainers = [ self.stdenv.lib.maintainers.andres ];
-  };
-})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 3f92fdf73746..5b6f3ab966dc 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1427,7 +1427,9 @@ let result = let callPackage = x : y : modifyPrio (newScope result.final x y);
 
   SMTPClient = callPackage ../development/libraries/haskell/SMTPClient {};
 
-  split = callPackage ../development/libraries/haskell/split {};
+  split_0_1_4_3 = callPackage ../development/libraries/haskell/split/0.1.4.3.nix {};
+  split_0_2 = callPackage ../development/libraries/haskell/split/0.2.nix {};
+  split = self.split_0_2;
 
   stbImage = callPackage ../development/libraries/haskell/stb-image {};
 
