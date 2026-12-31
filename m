From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/27] opencascade-occt: format package expression
Date: Thu, 31 Dec 2026 01:46:51 +0000
Message-ID: <609675.patch.1cfdac3bed6c@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/1cfdac3bed6c09a390c0d6f28370ab4f0b5f8001
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencascade-occt/package.nix | 29 ++++++++++----------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
index c6ad11e4bca4..336b597a5ab9 100644
--- a/pkgs/by-name/op/opencascade-occt/package.nix
+++ b/pkgs/by-name/op/opencascade-occt/package.nix
@@ -28,20 +28,21 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Zp4m+f1wrzynoCrzIwvYELUXsY/NQIBY+HFk5UteufI=";
   };
 
-  patches = lib.optionals (lib.versionOlder finalAttrs.version "7.9") [
-    # fix compilation on darwin against latest version of freetype
-    # https://gitlab.freedesktop.org/freetype/freetype/-/merge_requests/330
-    (fetchpatch {
-      url = "https://github.com/Open-Cascade-SAS/OCCT/commit/7236e83dcc1e7284e66dc61e612154617ef715d6.diff";
-      hash = "sha256-NoC2mE3DG78Y0c9UWonx1vmXoU4g5XxFUT3eVXqLU60=";
-    })
-  ]
-  ++ lib.optionals withVtk [
-    # X11/Xutil.h's AllValues macro conflicts with VTK headers
-    ./vtk-allvalues.patch
-    # OCCT undefines X11 Status, but VTK 9.7 vtkX11Functions.h still uses it
-    ./vtk-status.patch
-  ];
+  patches =
+    lib.optionals (lib.versionOlder finalAttrs.version "7.9") [
+      # fix compilation on darwin against latest version of freetype
+      # https://gitlab.freedesktop.org/freetype/freetype/-/merge_requests/330
+      (fetchpatch {
+        url = "https://github.com/Open-Cascade-SAS/OCCT/commit/7236e83dcc1e7284e66dc61e612154617ef715d6.diff";
+        hash = "sha256-NoC2mE3DG78Y0c9UWonx1vmXoU4g5XxFUT3eVXqLU60=";
+      })
+    ]
+    ++ lib.optionals withVtk [
+      # X11/Xutil.h's AllValues macro conflicts with VTK headers
+      ./vtk-allvalues.patch
+      # OCCT undefines X11 Status, but VTK 9.7 vtkX11Functions.h still uses it
+      ./vtk-status.patch
+    ];
 
   # Exclude TKIVtkDraw toolkits cause VTK has no glx support on darwin
   postPatch = lib.optionalString (withVtk && stdenv.hostPlatform.isDarwin) ''
