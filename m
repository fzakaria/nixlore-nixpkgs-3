From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] haskell-diagrams: Move main libs into single dir.
Date: Sun, 09 Sep 2012 05:27:46 +0000
Message-ID: <126.patch.3badff12b3e6@nixpkgs.nixlore.dev>
In-Reply-To: <126@nixpkgs.nixlore.dev>
References: <126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126/commits/3badff12b3e6416ec9b7dae914fdf5e04792d963
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That way we have all diagrams specific stuff in one directory, which coulde make
it easier for code-reuse in the future.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 .../haskell/diagrams-cairo/default.nix        | 18 ------------------
 .../haskell/diagrams-core/default.nix         | 18 ------------------
 .../haskell/diagrams-lib/default.nix          | 19 -------------------
 .../libraries/haskell/diagrams/cairo.nix      | 18 ++++++++++++++++++
 .../libraries/haskell/diagrams/core.nix       | 18 ++++++++++++++++++
 .../libraries/haskell/diagrams/default.nix    | 15 ---------------
 .../libraries/haskell/diagrams/diagrams.nix   | 15 +++++++++++++++
 .../libraries/haskell/diagrams/lib.nix        | 19 +++++++++++++++++++
 pkgs/top-level/haskell-packages.nix           |  8 ++++----
 9 files changed, 74 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/development/libraries/haskell/diagrams-cairo/default.nix
 delete mode 100644 pkgs/development/libraries/haskell/diagrams-core/default.nix
 delete mode 100644 pkgs/development/libraries/haskell/diagrams-lib/default.nix
 create mode 100644 pkgs/development/libraries/haskell/diagrams/cairo.nix
 create mode 100644 pkgs/development/libraries/haskell/diagrams/core.nix
 delete mode 100644 pkgs/development/libraries/haskell/diagrams/default.nix
 create mode 100644 pkgs/development/libraries/haskell/diagrams/diagrams.nix
 create mode 100644 pkgs/development/libraries/haskell/diagrams/lib.nix

diff --git a/pkgs/development/libraries/haskell/diagrams-cairo/default.nix b/pkgs/development/libraries/haskell/diagrams-cairo/default.nix
deleted file mode 100644
index e0e18597d730..000000000000
--- a/pkgs/development/libraries/haskell/diagrams-cairo/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ cabal, cairo, cmdargs, diagramsCore, diagramsLib, filepath, gtk
-, mtl, split
-}:
-
-cabal.mkDerivation (self: {
-  pname = "diagrams-cairo";
-  version = "0.5.0.2";
-  sha256 = "1wwk65c2cx7rkhmai5spms791fjhl3snwhj0w9399q8pgj6g4lj8";
-  buildDepends = [
-    cairo cmdargs diagramsCore diagramsLib filepath gtk mtl split
-  ];
-  meta = {
-    homepage = "http://projects.haskell.org/diagrams";
-    description = "Cairo backend for diagrams drawing EDSL";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/libraries/haskell/diagrams-core/default.nix b/pkgs/development/libraries/haskell/diagrams-core/default.nix
deleted file mode 100644
index 365e27371319..000000000000
--- a/pkgs/development/libraries/haskell/diagrams-core/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ cabal, MemoTrie, newtype, semigroups, vectorSpace
-, vectorSpacePoints
-}:
-
-cabal.mkDerivation (self: {
-  pname = "diagrams-core";
-  version = "0.5.0.1";
-  sha256 = "073fk9cxm1kh92alr51dgwps9wxc5w3470axc6q7w91sk5cskpxy";
-  buildDepends = [
-    MemoTrie newtype semigroups vectorSpace vectorSpacePoints
-  ];
-  meta = {
-    homepage = "http://projects.haskell.org/diagrams";
-    description = "Core libraries for diagrams EDSL";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/libraries/haskell/diagrams-lib/default.nix b/pkgs/development/libraries/haskell/diagrams-lib/default.nix
deleted file mode 100644
index d5c386c1e1f7..000000000000
--- a/pkgs/development/libraries/haskell/diagrams-lib/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ cabal, active, colour, dataDefault, diagramsCore, newtype
-, NumInstances, semigroups, vectorSpace
-}:
-
-cabal.mkDerivation (self: {
-  pname = "diagrams-lib";
-  version = "0.5.0.1";
-  sha256 = "0spfsllr2z064cxkdqcij02f0ikxxmll2dqj7rfikp4738wj21dy";
-  buildDepends = [
-    active colour dataDefault diagramsCore newtype NumInstances
-    semigroups vectorSpace
-  ];
-  meta = {
-    homepage = "http://projects.haskell.org/diagrams";
-    description = "Embedded domain-specific language for declarative graphics";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/libraries/haskell/diagrams/cairo.nix b/pkgs/development/libraries/haskell/diagrams/cairo.nix
new file mode 100644
index 000000000000..e0e18597d730
--- /dev/null
+++ b/pkgs/development/libraries/haskell/diagrams/cairo.nix
@@ -0,0 +1,18 @@
+{ cabal, cairo, cmdargs, diagramsCore, diagramsLib, filepath, gtk
+, mtl, split
+}:
+
+cabal.mkDerivation (self: {
+  pname = "diagrams-cairo";
+  version = "0.5.0.2";
+  sha256 = "1wwk65c2cx7rkhmai5spms791fjhl3snwhj0w9399q8pgj6g4lj8";
+  buildDepends = [
+    cairo cmdargs diagramsCore diagramsLib filepath gtk mtl split
+  ];
+  meta = {
+    homepage = "http://projects.haskell.org/diagrams";
+    description = "Cairo backend for diagrams drawing EDSL";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/development/libraries/haskell/diagrams/core.nix b/pkgs/development/libraries/haskell/diagrams/core.nix
new file mode 100644
index 000000000000..365e27371319
--- /dev/null
+++ b/pkgs/development/libraries/haskell/diagrams/core.nix
@@ -0,0 +1,18 @@
+{ cabal, MemoTrie, newtype, semigroups, vectorSpace
+, vectorSpacePoints
+}:
+
+cabal.mkDerivation (self: {
+  pname = "diagrams-core";
+  version = "0.5.0.1";
+  sha256 = "073fk9cxm1kh92alr51dgwps9wxc5w3470axc6q7w91sk5cskpxy";
+  buildDepends = [
+    MemoTrie newtype semigroups vectorSpace vectorSpacePoints
+  ];
+  meta = {
+    homepage = "http://projects.haskell.org/diagrams";
+    description = "Core libraries for diagrams EDSL";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/development/libraries/haskell/diagrams/default.nix b/pkgs/development/libraries/haskell/diagrams/default.nix
deleted file mode 100644
index 21c3a7a28f60..000000000000
--- a/pkgs/development/libraries/haskell/diagrams/default.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{ cabal, diagramsCairo, diagramsCore, diagramsLib }:
-
-cabal.mkDerivation (self: {
-  pname = "diagrams";
-  version = "0.5";
-  sha256 = "163h2fg3gpmsfm57gjyja2rxh9pl6s3xnzlidfdy201zbk1mzdg5";
-  buildDepends = [ diagramsCairo diagramsCore diagramsLib ];
-  noHaddock = true;
-  meta = {
-    homepage = "http://projects.haskell.org/diagrams";
-    description = "Embedded domain-specific language for declarative vector graphics";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/libraries/haskell/diagrams/diagrams.nix b/pkgs/development/libraries/haskell/diagrams/diagrams.nix
new file mode 100644
index 000000000000..21c3a7a28f60
--- /dev/null
+++ b/pkgs/development/libraries/haskell/diagrams/diagrams.nix
@@ -0,0 +1,15 @@
+{ cabal, diagramsCairo, diagramsCore, diagramsLib }:
+
+cabal.mkDerivation (self: {
+  pname = "diagrams";
+  version = "0.5";
+  sha256 = "163h2fg3gpmsfm57gjyja2rxh9pl6s3xnzlidfdy201zbk1mzdg5";
+  buildDepends = [ diagramsCairo diagramsCore diagramsLib ];
+  noHaddock = true;
+  meta = {
+    homepage = "http://projects.haskell.org/diagrams";
+    description = "Embedded domain-specific language for declarative vector graphics";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/development/libraries/haskell/diagrams/lib.nix b/pkgs/development/libraries/haskell/diagrams/lib.nix
new file mode 100644
index 000000000000..d5c386c1e1f7
--- /dev/null
+++ b/pkgs/development/libraries/haskell/diagrams/lib.nix
@@ -0,0 +1,19 @@
+{ cabal, active, colour, dataDefault, diagramsCore, newtype
+, NumInstances, semigroups, vectorSpace
+}:
+
+cabal.mkDerivation (self: {
+  pname = "diagrams-lib";
+  version = "0.5.0.1";
+  sha256 = "0spfsllr2z064cxkdqcij02f0ikxxmll2dqj7rfikp4738wj21dy";
+  buildDepends = [
+    active colour dataDefault diagramsCore newtype NumInstances
+    semigroups vectorSpace
+  ];
+  meta = {
+    homepage = "http://projects.haskell.org/diagrams";
+    description = "Embedded domain-specific language for declarative graphics";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 541eb17d6556..3f92fdf73746 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -627,16 +627,16 @@ let result = let callPackage = x : y : modifyPrio (newScope result.final x y);
 
   derp = callPackage ../development/libraries/haskell/derp {};
 
-  diagrams = callPackage ../development/libraries/haskell/diagrams {};
+  diagrams = callPackage ../development/libraries/haskell/diagrams/diagrams.nix {};
 
-  diagramsCairo = callPackage ../development/libraries/haskell/diagrams-cairo {
+  diagramsCairo = callPackage ../development/libraries/haskell/diagrams/cairo.nix {
     split = self.split_0_1_4_3;
     cmdargs = self.cmdargs_0_9_7;
   };
 
-  diagramsCore = callPackage ../development/libraries/haskell/diagrams-core {};
+  diagramsCore = callPackage ../development/libraries/haskell/diagrams/core.nix {};
 
-  diagramsLib = callPackage ../development/libraries/haskell/diagrams-lib {};
+  diagramsLib = callPackage ../development/libraries/haskell/diagrams/lib.nix {};
 
   Diff = callPackage ../development/libraries/haskell/Diff {};
 
