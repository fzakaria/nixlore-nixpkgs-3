From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] python3Packages.graph-tool: fix boost / boost::python
Date: Fri, 11 Dec 2026 15:23:29 +0000
Message-ID: <600851.patch.ebf879a5bef7@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/ebf879a5bef7e5630c2a63c52bc0620a0f271cf8
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152329.6o7teukaVkU9GejJVFkWfxFPCYTvAj98pV8-yd9WZPI@z>

---
 .../python-modules/graph-tool/default.nix        | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index f9feb2b043b4..7c44b9a46cc1 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -16,6 +16,7 @@
   mpfr,
   numpy,
   pkg-config,
+  pkgs,
   pycairo,
   pygobject3,
   python,
@@ -27,12 +28,6 @@
   gitUpdater,
 }:
 
-let
-  boost' = boost.override {
-    enablePython = true;
-    inherit python;
-  };
-in
 buildPythonPackage (finalAttrs: {
   pname = "graph-tool";
   version = "3.9";
@@ -53,7 +48,11 @@ buildPythonPackage (finalAttrs: {
 
   configureFlags =
     lib.mapAttrsToList (lib.withFeatureAs true) {
-      boost-libdir = "${lib.getLib boost'}/lib";
+      boost-context = "boost_context";
+      boost-coroutine = "boost_coroutine";
+      boost-graph = "boost_graph";
+      boost-iostreams = "boost_iostreams";
+      boost-regex = "boost_regex";
       cgal = lib.getDev cgal;
       python-module-path = "$(out)/${python.sitePackages}";
     }
@@ -80,7 +79,8 @@ buildPythonPackage (finalAttrs: {
 
   # https://graph-tool.skewed.de/installation.html#manual-compilation
   buildInputs = [
-    boost'
+    pkgs.boost
+    boost
     cairomm_1_16
     cgal
     expat
