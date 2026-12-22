From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/27] dolfinx: use ufcx
Date: Tue, 22 Dec 2026 14:24:37 +0000
Message-ID: <605994.patch.0241cba080af@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/0241cba080afef1db75cbf4581466779416e56c7
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142437.i4SJudWx812_XPJ2OwRhI9-8DuEAHp_tcKxBQMoLpNw@z>

---
 pkgs/by-name/do/dolfinx/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dolfinx/package.nix b/pkgs/by-name/do/dolfinx/package.nix
index 96fdfc7a83f9..84b9584f339f 100644
--- a/pkgs/by-name/do/dolfinx/package.nix
+++ b/pkgs/by-name/do/dolfinx/package.nix
@@ -11,8 +11,8 @@
   slepc,
   kahip,
   adios2,
-  python3Packages,
   basix,
+  ufcx,
   catch2_3,
   testers,
   withParmetis ? false,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     dolfinxPackages.slepc
     dolfinxPackages.adios2
     basix
-    python3Packages.fenics-ffcx
+    ufcx
   ];
 
   cmakeDir = "../cpp";
@@ -66,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "DOLFINX_ENABLE_ADIOS2" "ON")
     # Find the installed C++ Basix instead of the Python module's directory.
     (lib.cmakeBool "DOLFINX_BASIX_PYTHON" false)
+    (lib.cmakeBool "DOLFINX_UFCX_PYTHON" false)
     (lib.cmakeFeature "DOLFINX_ENABLE_HDF5" "ON")
     (lib.cmakeFeature "DOLFINX_ENABLE_PETSC" "ON")
     (lib.cmakeFeature "DOLFINX_ENABLE_PARMETIS" (if withParmetis then "ON" else "OFF"))
