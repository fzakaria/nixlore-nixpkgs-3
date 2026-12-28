From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/74] python3Packages.hyperion-py: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:32 +0000
Message-ID: <608646.patch.8e0adfb95229@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/8e0adfb95229e059352c3b5a616935fcd109b6ce
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201532.yKXTDup25_J5myOwux2F-bxF2e1bX7zeVL5wy6QwGcQ@z>

---
 pkgs/development/python-modules/hyperion-py/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hyperion-py/default.nix b/pkgs/development/python-modules/hyperion-py/default.nix
index ba97e43fc707..ede541149233 100644
--- a/pkgs/development/python-modules/hyperion-py/default.nix
+++ b/pkgs/development/python-modules/hyperion-py/default.nix
@@ -8,7 +8,7 @@
   pytest-asyncio_0,
   pytest-cov-stub,
   pytest-timeout,
-  pytestCheckHook,
+  pytest9_1CheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -29,10 +29,13 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytest-asyncio_0
-    (pytest-aiohttp.override { pytest-asyncio = pytest-asyncio_0; })
+    (pytest-aiohttp.override {
+      pytest-asyncio = pytest-asyncio_0;
+      pytestCheckHook = pytest9_1CheckHook;
+    })
     pytest-cov-stub
     pytest-timeout
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   pythonImportsCheck = [ "hyperion" ];
