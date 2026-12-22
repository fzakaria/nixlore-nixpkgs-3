From: "Cursor Agent" <cursoragent@cursor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] python3Packages.fenics-ffcx: 0.11.0 -> 0.12.0
Date: Tue, 22 Dec 2026 14:24:20 +0000
Message-ID: <605994.patch.50829a3b5884@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/50829a3b588414d990e8a99705c2defdf2754a07
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142420.3FoZ_VnFMH4B1AATjBJ5EEy8DFT9zDAoWKbFDgqmbKg@z>

Share version and source with the ufcx package.

Diff: https://github.com/FEniCS/ffcx/compare/v0.11.0...v0.12.0
Changelog: https://github.com/FEniCS/ffcx/releases/tag/v0.12.0
Assisted-by: Antigravity (Gemini 4 Neon)
Co-authored-by: qbisicwate <qbisicwate@gmail.com>
---
 .../python-modules/fenics-ffcx/default.nix        | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/fenics-ffcx/default.nix b/pkgs/development/python-modules/fenics-ffcx/default.nix
index b48a2e848abd..9ae3dff1cbfe 100644
--- a/pkgs/development/python-modules/fenics-ffcx/default.nix
+++ b/pkgs/development/python-modules/fenics-ffcx/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  ufcx,
   setuptools,
   numpy,
   cffi,
@@ -15,20 +15,9 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fenics-ffcx";
-  version = "0.11.0";
+  inherit (ufcx) version src;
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
