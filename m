From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/27] paraview: set CMP0076 inside VisItLib for external VTK builds
Date: Thu, 31 Dec 2026 01:46:33 +0000
Message-ID: <609675.patch.80f56e50350b@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/80f56e50350bc5a696d0b1824a3199160d8d9698
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014633.78dF3dgPmfUpk3bB2xZkmLPUxyjYnYQRZQpvcKRt1PU@z>

VisItBridge sets CMP0076 NEW in Library/CMakeLists.txt, but with an
external VTK the subdirectory is added from vtk_module_third_party_internal,
which carries the CMake 3.12 policies of vtk-config.cmake. Relative
target_sources() paths then fail to resolve.
---
 pkgs/by-name/pa/paraview/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pa/paraview/package.nix b/pkgs/by-name/pa/paraview/package.nix
index a581350eac32..3103244af5af 100644
--- a/pkgs/by-name/pa/paraview/package.nix
+++ b/pkgs/by-name/pa/paraview/package.nix
@@ -37,6 +37,13 @@ stdenv.mkDerivation (finalAttrs: {
     # See https://gitlab.kitware.com/paraview/paraview/-/issues/23043.
     substituteInPlace Remoting/Core/vtkPVFileInformation.cxx \
       --replace-fail "return resource_dir;" "return \"$out/share/paraview\";"
+
+    # With an external VTK, vtk_module_third_party_internal runs with the
+    # CMake 3.12 policies of vtk-config.cmake, so the CMP0076 setting in
+    # Library/CMakeLists.txt does not reach VisItLib.
+    substituteInPlace Utilities/VisItBridge/Library/VisItLib/CMakeLists.txt \
+      --replace-fail "project(VisItBridgePlugin)" "project(VisItBridgePlugin)
+    cmake_policy(SET CMP0076 NEW)"
   '';
 
   nativeBuildInputs = [
