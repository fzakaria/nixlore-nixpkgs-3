From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.websocket-client: run tests
Date: Fri, 18 Dec 2026 03:11:39 +0000
Message-ID: <604039.patch.34e9bf9ad516@nixpkgs.nixlore.dev>
In-Reply-To: <604039@nixpkgs.nixlore.dev>
References: <604039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604039/commits/34e9bf9ad5160d7b3ccf24b2704aeb487d2c12ba
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../websocket-client/default.nix              | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/websocket-client/default.nix b/pkgs/development/python-modules/websocket-client/default.nix
index b531ae124a57..e06345dadb3a 100644
--- a/pkgs/development/python-modules/websocket-client/default.nix
+++ b/pkgs/development/python-modules/websocket-client/default.nix
@@ -1,21 +1,22 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pytestCheckHook,
   python-socks,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "websocket-client";
   version = "1.9.2";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "websocket_client";
-    inherit version;
-    hash = "sha256-D8tXVFhIvoaZLhKCGP2W3Yemdp/9salo3/eWMrhWBNA=";
+  src = fetchFromGitHub {
+    owner = "websocket-client";
+    repo = "websocket-client";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yqB+8PdMDixKYegLiaU/fYbYmpOcnvH/CFEYZTG9gUQ=";
   };
 
   build-system = [ setuptools ];
@@ -27,16 +28,22 @@ buildPythonPackage rec {
     ];
   };
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlags = [
+    "websocket/tests"
+  ];
 
   pythonImportsCheck = [ "websocket" ];
 
   meta = {
     description = "Websocket client for Python";
     homepage = "https://github.com/websocket-client/websocket-client";
-    changelog = "https://github.com/websocket-client/websocket-client/blob/v${version}/ChangeLog";
+    changelog = "https://github.com/websocket-client/websocket-client/blob/${finalAttrs.src.tag}/ChangeLog";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "wsdump";
   };
-}
+})
