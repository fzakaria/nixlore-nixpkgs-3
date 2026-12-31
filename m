From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/27] catalyst: use external conduit
Date: Thu, 31 Dec 2026 01:46:26 +0000
Message-ID: <609675.patch.438c1a58b438@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/438c1a58b4389fee849b9f0ada82e305d38cb04c
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014626.136s4xTO_Hj7aaJRx_HK0Nzy85U57UCEoPubJjXoNNA@z>

---
 pkgs/by-name/ca/catalyst/package.nix | 44 ++++++++++++++++++----------
 1 file changed, 29 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ca/catalyst/package.nix b/pkgs/by-name/ca/catalyst/package.nix
index 3bf6a6cc5bbe..2e570533923d 100644
--- a/pkgs/by-name/ca/catalyst/package.nix
+++ b/pkgs/by-name/ca/catalyst/package.nix
@@ -5,6 +5,7 @@
   cmake,
   gfortran,
   mpi,
+  conduit,
   python3Packages,
   ctestCheckHook,
   mpiCheckPhaseHook,
@@ -16,7 +17,17 @@
   testers,
   catalyst,
 }:
-
+let
+  conduit' = conduit.override {
+    inherit
+      mpi
+      mpiSupport
+      python3Packages
+      pythonSupport
+      fortranSupport
+      ;
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "catalyst";
   version = "2.1.0";
@@ -40,25 +51,28 @@ stdenv.mkDerivation (finalAttrs: {
     gfortran
   ];
 
-  propagatedBuildInputs =
-    # create meta package providing dist-info for python3Packages.catalyst that common cmake build does not do
-    lib.optional pythonSupport (
-      python3Packages.mkPythonMetaPackage {
-        inherit (finalAttrs) pname version meta;
-        dependencies =
-          with python3Packages;
-          [
-            numpy
-          ]
-          ++ lib.optional mpiSupport (mpi4py.override { inherit mpi; });
-      }
-    )
-    ++ lib.optional mpiSupport mpi;
+  propagatedBuildInputs = [
+    conduit'
+  ]
+  # create meta package providing dist-info for python3Packages.catalyst that common cmake build does not do
+  ++ lib.optional pythonSupport (
+    python3Packages.mkPythonMetaPackage {
+      inherit (finalAttrs) pname version meta;
+      dependencies =
+        with python3Packages;
+        [
+          numpy
+        ]
+        ++ lib.optional mpiSupport (mpi4py.override { inherit mpi; });
+    }
+  )
+  ++ lib.optional mpiSupport mpi;
 
   cmakeFlags = [
     (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
     (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeBool "CATALYST_WITH_EXTERNAL_CONDUIT" true)
     (lib.cmakeBool "CATALYST_USE_MPI" mpiSupport)
     (lib.cmakeBool "CATALYST_WRAP_PYTHON" pythonSupport)
     (lib.cmakeBool "CATALYST_WRAP_FORTRAN" fortranSupport)
