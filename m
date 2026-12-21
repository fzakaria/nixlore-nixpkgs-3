From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vtk: pin to 1.14 api compat
Date: Mon, 21 Dec 2026 19:08:17 +0000
Message-ID: <605656.patch.c5fc8f030355@nixpkgs.nixlore.dev>
In-Reply-To: <605656@nixpkgs.nixlore.dev>
References: <605656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605656/commits/c5fc8f03035541826da4cbb525be9924d1bf16e3
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vtk/generic.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 6266a60126d1..bd47ab37bb43 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -107,6 +107,7 @@ let
     hdf5 = hdf5.override {
       inherit mpi mpiSupport;
       cppSupport = !mpiSupport;
+      apiVersion = "v114";
     };
     netcdf = self.callPackage netcdf.override { };
     catalyst = self.callPackage catalyst.override { };
@@ -128,7 +129,10 @@ stdenv.mkDerivation (finalAttrs: {
   # The vendored pegtl module creates a `pegtl` CMake target, which clashes with the `pegtl` target
   # exported by openusd >= 26.05 when VTK::IOUSD calls find_package(pxr).
   # Rename the module VTK::pegtl -> VTK::vtkpegtl so that its target becomes `vtkpegtl`.
-  postPatch = lib.optionalString (lib.versionAtLeast version "9.6") ''
+  postPatch = ''
+    substituteInPlace ThirdParty/hdf5/CMakeLists.txt \
+      --replace-fail 'HDF5_IS_PARALLEL' 'HDF5_PROVIDES_PARALLEL'
+  '' + lib.optionalString (lib.versionAtLeast version "9.6") ''
     substituteInPlace ThirdParty/pegtl/vtk.module Common/DataModel/vtk.module IO/MotionFX/vtk.module \
       --replace-fail \
         "VTK::pegtl" \
