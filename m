From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/27] paraview: don't wrap VTK::RenderingWebXR with external VTK
Date: Thu, 31 Dec 2026 01:46:34 +0000
Message-ID: <609675.patch.38f165d92b09@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/38f165d92b095a54c322f6e984e5c94b0d7b598c
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014634.UjU5K9YTAi1-ucXllAU4KT1ZylFYcYOpPKd2T0W8IU4@z>

VTK installs vtkWebXR.h only for Emscripten builds, although the installed
vtkWebXRRenderWindowInteractor.h includes it. The module is only reached
through an optional dependency of VTK::SerializationManager.
---
 pkgs/by-name/pa/paraview/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pa/paraview/package.nix b/pkgs/by-name/pa/paraview/package.nix
index 3103244af5af..93e84c36f02e 100644
--- a/pkgs/by-name/pa/paraview/package.nix
+++ b/pkgs/by-name/pa/paraview/package.nix
@@ -44,6 +44,13 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace Utilities/VisItBridge/Library/VisItLib/CMakeLists.txt \
       --replace-fail "project(VisItBridgePlugin)" "project(VisItBridgePlugin)
     cmake_policy(SET CMP0076 NEW)"
+
+    # VTK::RenderingWebXR is pulled in as an optional dependency of
+    # VTK::SerializationManager, but VTK only installs vtkWebXR.h on Emscripten,
+    # so its client-server wrappers fail to compile against an external VTK.
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '  search_dependent_targets(''${vtk_modules})' '  search_dependent_targets(''${vtk_modules})
+    list(REMOVE_ITEM vtk_modules VTK::RenderingWebXR)'
   '';
 
   nativeBuildInputs = [
