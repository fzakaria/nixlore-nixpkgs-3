From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.graph-tool: 3.9 -> 4.6
Date: Wed, 09 Dec 2026 13:52:02 +0000
Message-ID: <599838.patch.b6c29eedfe36@nixpkgs.nixlore.dev>
In-Reply-To: <599838@nixpkgs.nixlore.dev>
References: <599838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599838/commits/b6c29eedfe36059fb1464afcfe839c3dfaf9ff8c
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.skewed.de/count0/graph-tool/-/compare/refs/tags/release-3.9..refs/tags/release-4.6
---
 .../python-modules/graph-tool/default.nix     | 24 ++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index f9feb2b043b4..ee1fc73ee2f1 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -4,9 +4,11 @@
   fetchurl,
   stdenv,
 
+  bliss,
   boost,
   cairomm_1_16,
   cgal,
+  eigen_5,
   expat,
   fontconfig,
   gobject-introspection,
@@ -14,7 +16,9 @@
   llvmPackages,
   matplotlib,
   mpfr,
+  nauty,
   numpy,
+  onetbb,
   pkg-config,
   pycairo,
   pygobject3,
@@ -32,15 +36,20 @@ let
     enablePython = true;
     inherit python;
   };
+  # use thread-safe variant of nauty
+  nauty' = nauty.overrideAttrs (prevAttrs: {
+    buildFlags = (prevAttrs.buildFlags or [ ]) ++ [ "TLSlibs" ];
+    installFlags = (prevAttrs.installFlags or [ ]) ++ [ "TLSinstall" ];
+  });
 in
 buildPythonPackage (finalAttrs: {
   pname = "graph-tool";
-  version = "3.9";
+  version = "4.6";
   pyproject = false;
 
   src = fetchurl {
     url = "https://downloads.skewed.de/graph-tool/graph-tool-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-gSqzV1yuE91vqtluTZMnl6enGoRICh6su4dPLrr8fGk=";
+    hash = "sha256-W2GKCaybI/Unx/Wdk6Yk/CcnpF80UQkotgeBA3Jlk34=";
   };
 
   postPatch =
@@ -55,8 +64,13 @@ buildPythonPackage (finalAttrs: {
     lib.mapAttrsToList (lib.withFeatureAs true) {
       boost-libdir = "${lib.getLib boost'}/lib";
       cgal = lib.getDev cgal;
-      python-module-path = "$(out)/${python.sitePackages}";
+      python-module-path = "${placeholder "out"}/${python.sitePackages}";
     }
+    ++ map (library: lib.withFeature true "system-" + library) [
+      "bliss"
+      "eigen"
+      "nauty"
+    ]
     ++ [
       # CXXFLAGS defaults to "-g -O2", if unset.
       # "-g" produces debugging information, which significantly increases
@@ -80,11 +94,15 @@ buildPythonPackage (finalAttrs: {
 
   # https://graph-tool.skewed.de/installation.html#manual-compilation
   buildInputs = [
+    bliss
     boost'
     cairomm_1_16
     cgal
+    eigen_5
     expat
     mpfr
+    nauty'
+    onetbb
   ]
   ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
 
