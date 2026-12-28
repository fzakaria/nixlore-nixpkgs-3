From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/73] python3Packages.python-homewizard-energy: fix build
Date: Mon, 28 Dec 2026 20:15:01 +0000
Message-ID: <608646.patch.a601b415d03a@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/a601b415d03aa8004b55e2bc173e08358a946c49
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-homewizard-energy/default.nix   | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-homewizard-energy/default.nix b/pkgs/development/python-modules/python-homewizard-energy/default.nix
index 4a1695ce2357..054ed5ef9bed 100644
--- a/pkgs/development/python-modules/python-homewizard-energy/default.nix
+++ b/pkgs/development/python-modules/python-homewizard-energy/default.nix
@@ -13,7 +13,7 @@
   poetry-core,
   pytest-asyncio,
   pytest-cov-stub,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   syrupy_5,
 }:
 
@@ -36,6 +36,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [
+    "multidict"
+  ];
+
   dependencies = [
     aiohttp
     async-timeout
@@ -52,7 +56,7 @@ buildPythonPackage (finalAttrs: {
     aresponses
     pytest-asyncio
     pytest-cov-stub
-    pytestCheckHook
+    pytest9_1CheckHook
     syrupy_5
   ];
 
