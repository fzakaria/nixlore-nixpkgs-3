From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] python3Packages.graph-tool: fix boost / boost::python
Date: Fri, 11 Dec 2026 15:23:29 +0000
Message-ID: <600851.patch.798a34030538@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/798a340305387ba6d8b89c0112b4f5244eaa1400
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152329.MP4rZg_hlnak4GW7BVJTuVhp-QRgi0ZAl3j_Ic3p6mk@z>

---
 .../python-modules/graph-tool/default.nix         | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index 47285d764bdb..6aa71ec07930 100644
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
@@ -58,7 +55,12 @@ buildPythonPackage (finalAttrs: {
 
   configureFlags =
     lib.mapAttrsToList (lib.withFeatureAs true) {
-      boost-libdir = "${lib.getLib boost'}/lib";
+      boost-context = "boost_context";
+      boost-coroutine = "boost_coroutine";
+      boost-graph = "boost_graph";
+      boost-iostreams = "boost_iostreams";
+      boost-json = "boost_json";
+      boost-regex = "boost_regex";
       cgal = lib.getDev cgal;
       python-module-path = "${placeholder "out"}/${python.sitePackages}";
     }
@@ -91,7 +93,8 @@ buildPythonPackage (finalAttrs: {
   # https://graph-tool.skewed.de/installation.html#manual-compilation
   buildInputs = [
     bliss
-    boost'
+    pkgs.boost
+    boost
     cairomm_1_16
     cgal
     eigen_5
