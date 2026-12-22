From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] python3Packages.fenics-ffcx: 0.11.0 -> 0.12.0
Date: Tue, 22 Dec 2026 14:24:20 +0000
Message-ID: <605994.patch.cd0001a6d627@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/cd0001a6d62720f6749be843dd3d18f4c4667a38
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Share version and source with the C++ fenics-ffcx package.

Diff: https://github.com/FEniCS/ffcx/compare/v0.11.0...v0.12.0
Changelog: https://github.com/FEniCS/ffcx/releases/tag/v0.12.0
---
 .../python-modules/fenics-ffcx/default.nix        | 15 ++-------------
 pkgs/top-level/python-packages.nix                |  4 +++-
 2 files changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/fenics-ffcx/default.nix b/pkgs/development/python-modules/fenics-ffcx/default.nix
index b48a2e848abd..80fa6f482dd8 100644
--- a/pkgs/development/python-modules/fenics-ffcx/default.nix
+++ b/pkgs/development/python-modules/fenics-ffcx/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fenics-ffcx,
   setuptools,
   numpy,
   cffi,
@@ -15,20 +15,9 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fenics-ffcx";
-  version = "0.11.0";
+  inherit (fenics-ffcx) version src;
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "fenics";
-    repo = "ffcx";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-pAnoCLf1ObJ2jDOdQ0cr3qu3z+rNeAVFPnvegp/KqeM=";
-  };
-
-  pythonRelaxDeps = [
-    "fenics-ufl"
-  ];
-
   build-system = [
     setuptools
   ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe877f25dee4..49e48d52ec3d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6221,7 +6221,9 @@ self: super: with self; {
 
   fenics-dolfinx = callPackage ../development/python-modules/fenics-dolfinx { };
 
-  fenics-ffcx = callPackage ../development/python-modules/fenics-ffcx { };
+  fenics-ffcx = callPackage ../development/python-modules/fenics-ffcx {
+    inherit (pkgs) fenics-ffcx;
+  };
 
   fenics-ufl = callPackage ../development/python-modules/fenics-ufl { };
 
