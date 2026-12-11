From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] python3Packages.graph-tool: fix boost / boost::python
Date: Fri, 11 Dec 2026 15:23:29 +0000
Message-ID: <600851.patch.24e409a1487b@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/24e409a1487be5e273b2bac07d279783103cd0fc
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/graph-tool/default.nix          | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index 47285d764bdb..3f1b22293bb1 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -20,6 +20,7 @@
   numpy,
   onetbb,
   pkg-config,
+  pkgs,
   pycairo,
   pygobject3,
   python,
@@ -32,10 +33,6 @@
 }:
 
 let
-  boost' = boost.override {
-    enablePython = true;
-    inherit python;
-  };
   nauty' = nauty.override { enableThreadsafe = true; };
 in
 buildPythonPackage (finalAttrs: {
@@ -58,7 +55,11 @@ buildPythonPackage (finalAttrs: {
 
   configureFlags =
     lib.mapAttrsToList (lib.withFeatureAs true) {
-      boost-libdir = "${lib.getLib boost'}/lib";
+      boost-context = "boost_context";
+      boost-coroutine = "boost_coroutine";
+      boost-graph = "boost_graph";
+      boost-iostreams = "boost_iostreams";
+      boost-regex = "boost_regex";
       cgal = lib.getDev cgal;
       python-module-path = "${placeholder "out"}/${python.sitePackages}";
     }
@@ -91,7 +92,8 @@ buildPythonPackage (finalAttrs: {
   # https://graph-tool.skewed.de/installation.html#manual-compilation
   buildInputs = [
     bliss
-    boost'
+    pkgs.boost
+    boost
     cairomm_1_16
     cgal
     eigen_5
