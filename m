From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-splot: unbreak by using Chart 0.17 instead of 1.0
Date: Fri, 06 Sep 2013 20:48:27 +0000
Message-ID: <927.patch.06190c58f5c6@nixpkgs.nixlore.dev>
In-Reply-To: <927@nixpkgs.nixlore.dev>
References: <927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/927/commits/06190c58f5c6fe66c0002bd541840b161061b371
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bring back the Chart 0.17 expression the way it was before the 1.0 bump
that broke splot.
---
 .../libraries/haskell/Chart/0.17.nix          | 19 +++++++++++++++++++
 .../tools/haskell/splot/default.nix           |  4 ++--
 pkgs/top-level/haskell-packages.nix           |  1 +
 3 files changed, 22 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/haskell/Chart/0.17.nix

diff --git a/pkgs/development/libraries/haskell/Chart/0.17.nix b/pkgs/development/libraries/haskell/Chart/0.17.nix
new file mode 100644
index 000000000000..dafa834e4d43
--- /dev/null
+++ b/pkgs/development/libraries/haskell/Chart/0.17.nix
@@ -0,0 +1,19 @@
+{ cabal, cairo, colour, dataAccessor, dataAccessorTemplate, mtl
+, time
+}:
+
+cabal.mkDerivation (self: {
+  pname = "Chart";
+  version = "0.17";
+  sha256 = "1ip1a61ryypwfzj6dc6n6pl92rflf7lqf1760ppjyg05q5pn6qxg";
+  buildDepends = [
+    cairo colour dataAccessor dataAccessorTemplate mtl time
+  ];
+  meta = {
+    homepage = "https://github.com/timbod7/haskell-chart/wiki";
+    description = "A library for generating 2D Charts and Plots";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+    maintainers = [ self.stdenv.lib.maintainers.andres ];
+  };
+})
diff --git a/pkgs/development/tools/haskell/splot/default.nix b/pkgs/development/tools/haskell/splot/default.nix
index f1b15a731d54..cbd31e82e1fc 100644
--- a/pkgs/development/tools/haskell/splot/default.nix
+++ b/pkgs/development/tools/haskell/splot/default.nix
@@ -1,4 +1,4 @@
-{ cabal, bytestringLexing, cairo, Chart, colour, HUnit, mtl
+{ cabal, bytestringLexing, cairo, Chart_0_17, colour, HUnit, mtl
 , strptime, time, vcsRevision
 }:
 
@@ -9,7 +9,7 @@ cabal.mkDerivation (self: {
   isLibrary = false;
   isExecutable = true;
   buildDepends = [
-    bytestringLexing cairo Chart colour HUnit mtl strptime time
+    bytestringLexing cairo Chart_0_17 colour HUnit mtl strptime time
     vcsRevision
   ];
   meta = {
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index e66f82d32e9a..f9843b46f01e 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -687,6 +687,7 @@ let result = let callPackage = x : y : modifyPrio (newScope result.finalReturn x
   cgi = self.cgi_3001_1_8_4;
 
   Chart = callPackage ../development/libraries/haskell/Chart {};
+  Chart_0_17 = callPackage ../development/libraries/haskell/Chart/0.17.nix {};
   ChartCairo = callPackage ../development/libraries/haskell/Chart-cairo {};
   ChartGtk = callPackage ../development/libraries/haskell/Chart-gtk {};
 
