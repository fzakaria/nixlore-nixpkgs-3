From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/73] python3Packages.pyaprilaire: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:44 +0000
Message-ID: <608646.patch.d09f9f12c9fb@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/d09f9f12c9fb02041f96a09600fa3660ae21996e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyaprilaire/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyaprilaire/default.nix b/pkgs/development/python-modules/pyaprilaire/default.nix
index ada2ff69f2de..fde3fc119f7f 100644
--- a/pkgs/development/python-modules/pyaprilaire/default.nix
+++ b/pkgs/development/python-modules/pyaprilaire/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   crc,
   setuptools,
   pytest-asyncio_0,
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pyaprilaire" ];
 
   nativeCheckInputs = [
-    pytestCheckHook
+    pytest9_1CheckHook
     pytest-asyncio_0
   ];
 
