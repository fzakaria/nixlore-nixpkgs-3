From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/27] elmerfem: fix build with VTK 9.7
Date: Thu, 31 Dec 2026 01:46:45 +0000
Message-ID: <609675.patch.d1de24a79456@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/d1de24a794566d22beec0d0d234ab2ba244c8a10
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014645.i7dsFL6WZbY6WP_ZkFkxE6hFxqagHL-ZvLi4yjRoA48@z>

Replace vtkRenderer::AddActor2D and RemoveActor2D, removed in VTK 9.7, with AddViewProp and RemoveViewProp.
---
 pkgs/by-name/el/elmerfem/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/el/elmerfem/package.nix b/pkgs/by-name/el/elmerfem/package.nix
index d5be0d806fe7..5bb636886739 100644
--- a/pkgs/by-name/el/elmerfem/package.nix
+++ b/pkgs/by-name/el/elmerfem/package.nix
@@ -50,6 +50,13 @@ stdenv.mkDerivation {
   ]
   ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
+  postPatch = ''
+    # VTK 9.7 removed vtkRenderer::AddActor2D and RemoveActor2D
+    substituteInPlace ElmerGUI/Application/vtkpost/vtkpost.cpp \
+      --replace-fail 'renderer->RemoveActor2D(textActor)' 'renderer->RemoveViewProp(textActor)' \
+      --replace-fail 'renderer->AddActor2D(textActor)' 'renderer->AddViewProp(textActor)'
+  '';
+
   preConfigure = ''
     patchShebangs ./
   '';
