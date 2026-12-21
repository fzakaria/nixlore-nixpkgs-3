From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vtk: pin hdf5 to 1.14 api compat
Date: Mon, 21 Dec 2026 19:08:17 +0000
Message-ID: <605656.patch.756ad41f4ec8@nixpkgs.nixlore.dev>
In-Reply-To: <605656@nixpkgs.nixlore.dev>
References: <605656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605656/commits/756ad41f4ec8513e1c6b488f99fe7aea159cd95c
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221190817.kVCK6dAFhcYL6fNg4dUCcjT4GbZErsitb0H3U0SvhhU@z>

---
 pkgs/development/libraries/vtk/generic.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 6266a60126d1..6d1c19664819 100644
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
@@ -128,7 +129,11 @@ stdenv.mkDerivation (finalAttrs: {
   # The vendored pegtl module creates a `pegtl` CMake target, which clashes with the `pegtl` target
   # exported by openusd >= 26.05 when VTK::IOUSD calls find_package(pxr).
   # Rename the module VTK::pegtl -> VTK::vtkpegtl so that its target becomes `vtkpegtl`.
-  postPatch = lib.optionalString (lib.versionAtLeast version "9.6") ''
+  postPatch = ''
+    substituteInPlace ThirdParty/hdf5/CMakeLists.txt \
+      --replace-fail 'HDF5_IS_PARALLEL' 'HDF5_PROVIDES_PARALLEL'
+  ''
+  + lib.optionalString (lib.versionAtLeast version "9.6") ''
     substituteInPlace ThirdParty/pegtl/vtk.module Common/DataModel/vtk.module IO/MotionFX/vtk.module \
       --replace-fail \
         "VTK::pegtl" \
