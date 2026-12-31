From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/27] vtk: fix h5hut build with external hdf5 2.x
Date: Thu, 31 Dec 2026 01:46:31 +0000
Message-ID: <609675.patch.e52568e00af6@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/e52568e00af611162a3094e78ad147b44f89219d
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014631.ML6yKyPCRQmJRwD-hifwuV56IX49CxGQ0cK62IFZa-I@z>

HDF5 2.x exports -D_GNU_SOURCE in INTERFACE_COMPILE_DEFINITIONS, so glibc
declares comparison_fn_t, which conflicts with h5hut's private typedef.
---
 pkgs/by-name/vt/vtk/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/vt/vtk/package.nix b/pkgs/by-name/vt/vtk/package.nix
index 2756177af174..cae22251aff4 100644
--- a/pkgs/by-name/vt/vtk/package.nix
+++ b/pkgs/by-name/vt/vtk/package.nix
@@ -149,6 +149,15 @@ stdenv.mkDerivation (finalAttrs: {
     rm CMake/patches/99/FindHDF5.cmake
     substituteInPlace CMake/vtkInstallCMakePackage.cmake \
       --replace-fail "  patches/99/FindHDF5.cmake" ""
+
+    # HDF5 >= 2.x propagates -D_GNU_SOURCE to its consumers, which exposes glibc's
+    # comparison_fn_t and clashes with the private typedef of the same name in h5hut.
+    substituteInPlace \
+      ThirdParty/h5hut/vtkh5hut/src/h5core/private/h5t_io.h \
+      ThirdParty/h5hut/vtkh5hut/src/h5core/h5t_io.c \
+      ThirdParty/h5hut/vtkh5hut/src/h5core/h5t_octree.c \
+      ThirdParty/h5hut/vtkh5hut/src/h5core/h5t_store.c \
+      --replace-fail "comparison_fn_t" "h5t_comparison_fn_t"
   '';
 
   outputs = [
