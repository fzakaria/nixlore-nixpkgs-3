From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/27] csxcad: fix build with VTK >= 9.6
Date: Thu, 31 Dec 2026 01:46:36 +0000
Message-ID: <609675.patch.eb942f4d207e@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/eb942f4d207ebb1a03a79d9f2d2fb799b57e81ec
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014636.0hSRoNhIjJI_sUdgV_n-VFxP05M0fSZUp47OQ4DpaFc@z>

VTK 9.6 stopped including <iostream> and exporting an unqualified 'cout' from vtkIOStream.h. Use std::cout, as upstream master does.
---
 pkgs/by-name/cs/csxcad/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cs/csxcad/package.nix b/pkgs/by-name/cs/csxcad/package.nix
index 73049736ce80..e0a24e093208 100644
--- a/pkgs/by-name/cs/csxcad/package.nix
+++ b/pkgs/by-name/cs/csxcad/package.nix
@@ -44,6 +44,12 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  postPatch = ''
+    # VTK >= 9.6 no longer exposes an unqualified 'cout' via vtkIOStream.h
+    substituteInPlace src/CSPropDiscMaterial.cpp \
+      --replace-fail $'\tcout << __func__' $'\tstd::cout << __func__'
+  '';
+
   buildInputs = [
     cgal
     boost
