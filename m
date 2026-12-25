From: "Flaviu Tamas" <me@flaviutamas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtk: fix build compatibility with OCCT 8
Date: Fri, 25 Dec 2026 18:05:08 +0000
Message-ID: <607326.patch.75ac1e9ac0c2@nixpkgs.nixlore.dev>
In-Reply-To: <607326@nixpkgs.nixlore.dev>
References: <607326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607326/commits/75ac1e9ac0c290b1c48136d77ccd595a140f69f8
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a step in getting FreeCAD 26.3 packaged with the proper OCCT 8
release.

Signed-off-by: Flaviu Tamas <me@flaviutamas.com>
---
 pkgs/development/libraries/vtk/generic.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 6d1c19664819..e8746ea22b29 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -11,6 +11,7 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
+  fetchpatch,
 
   # common dependencies
   tk,
@@ -124,7 +125,16 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vtk";
-  inherit version patches;
+  inherit version;
+
+  patches = patches ++ lib.optionals (lib.versionAtLeast opencascade-occt.version "8") [
+    (fetchpatch {
+      name = "fix-occt-8.patch";
+      url = "https://github.com/Kitware/VTK/commit/19d075282e7612f2891c8b2b32a169cac0ef910b.patch";
+      includes = [ "IO/OCCT/vtkOCCTReader.cxx" ];
+      hash = "sha256-5PF4Uj94OYmDZhr5QGHSxT71oU0ILWejfuYmWO28usM=";
+    })
+  ];
 
   # The vendored pegtl module creates a `pegtl` CMake target, which clashes with the `pegtl` target
   # exported by openusd >= 26.05 when VTK::IOUSD calls find_package(pxr).
