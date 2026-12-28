From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/73] python3Packages.rainbowminer-api-client: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:55 +0000
Message-ID: <608646.patch.ef1b997e5aeb@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/ef1b997e5aebcada867bcf1e081d21ff0d5aafa8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rainbowminer-api-client/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rainbowminer-api-client/default.nix b/pkgs/development/python-modules/rainbowminer-api-client/default.nix
index 3dd0a0515653..039cf7b2f8c4 100644
--- a/pkgs/development/python-modules/rainbowminer-api-client/default.nix
+++ b/pkgs/development/python-modules/rainbowminer-api-client/default.nix
@@ -9,7 +9,7 @@
   pydantic,
   yarl,
   pytest-aiohttp,
-  pytestCheckHook,
+  pytest9_1CheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -41,7 +41,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytest-aiohttp
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   pythonImportsCheck = [ "rainbowminer_api_client" ];
