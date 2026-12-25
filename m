From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytaglib: 3.2.0 -> 4.0.1
Date: Fri, 25 Dec 2026 14:29:42 +0000
Message-ID: <607237.patch.54a8d6c4f25f@nixpkgs.nixlore.dev>
In-Reply-To: <607237@nixpkgs.nixlore.dev>
References: <607237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607237/commits/54a8d6c4f25f8270665db8ed9b151abf0faf6d71
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/supermihi/pytaglib/blob/v4.0.1/CHANGELOG.md

diff: https://github.com/supermihi/pytaglib/compare/v3.2.0...v4.0.1
---
 .../python-modules/pytaglib/default.nix       | 29 ++++++++++++++-----
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pytaglib/default.nix b/pkgs/development/python-modules/pytaglib/default.nix
index d4d198b2d1d0..00619a65305d 100644
--- a/pkgs/development/python-modules/pytaglib/default.nix
+++ b/pkgs/development/python-modules/pytaglib/default.nix
@@ -1,37 +1,50 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-  taglib,
+  cmake,
   cython,
+  cython-cmake,
+  fetchFromGitHub,
+  ninja,
   pytestCheckHook,
-  setuptools,
+  scikit-build-core,
+  taglib,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pytaglib";
-  version = "3.2.0";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "supermihi";
     repo = "pytaglib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-529U71Lvs6QufcG3yBeywyGc2ukYYfFHIf6TFjt+k3U=";
+    hash = "sha256-QQ/kSuu1BUQBIC8Pk2wDqe2PuuSjVYyhME1wHVUmpgM=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "cython==3.2.4" "cython"
+      --replace-fail "cython==3.3.2" "cython"
   '';
 
-  build-system = [ setuptools ];
+  build-system = [
+    cython
+    cython-cmake
+    scikit-build-core
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
 
   buildInputs = [
-    cython
     taglib
   ];
 
+  dontUseCmakeConfigure = true;
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "taglib" ];
