From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/27] mirtk: fix build with VTK >= 9.6
Date: Thu, 31 Dec 2026 01:46:38 +0000
Message-ID: <609675.patch.49a8ddffcc82@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/49a8ddffcc824169d3cc5e880618d472bcda15c0
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014638.aWi0kdgX-8xGoxeIDL-UIo9JSUiEaWJYHgFoY7IiuJk@z>

VTK 9.6 stopped exporting unqualified cout/cerr from vtkIOStream.h. The
Viewer sources live outside namespace mirtk, where mirtk/Stream.h declares
them, so qualify those uses with std::.
---
 pkgs/by-name/mi/mirtk/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mi/mirtk/package.nix b/pkgs/by-name/mi/mirtk/package.nix
index ddbcbb0db5a3..d29f68d2d99c 100644
--- a/pkgs/by-name/mi/mirtk/package.nix
+++ b/pkgs/by-name/mi/mirtk/package.nix
@@ -55,6 +55,9 @@ stdenv.mkDerivation {
 
     substituteInPlace {ThirdParty/LBFGS,Packages/Deformable,Packages/Mapping,Packages/Scripting,Packages/Viewer}/CMakeLists.txt \
       --replace-fail "cmake_minimum_required(VERSION 2.8.12 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
+
+    # VTK >= 9.6 no longer exposes unqualified 'cout'/'cerr' via vtkIOStream.h
+    find Packages/Viewer -name '*.cc' -exec sed -i -E 's/(^|[^:[:alnum:]_])(cerr|cout)\b/\1std::\2/g' {} +
   '';
 
   postInstall = ''
