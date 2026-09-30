From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/24] python3Packages.websocket-client: 1.9.0 -> 1.9.2
Date: Wed, 30 Sep 2026 16:36:44 +0000
Message-ID: <568727.patch.4336958711ee@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/4336958711ee6654018bee17dc0229cc8124dd36
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163644.EHfXKlzIbIjfLupGylLjqdM9DT_h0Ca8bHNPiNOh6Gw@z>

Changelog: https://github.com/websocket-client/websocket-client/blob/v1.9.2/ChangeLog
---
 .../websocket-client/default.nix              | 27 ++++++++++++-------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/websocket-client/default.nix b/pkgs/development/python-modules/websocket-client/default.nix
index 0406163982b5..e06345dadb3a 100644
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
-  version = "1.9.0";
+  version = "1.9.2";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "websocket_client";
-    inherit version;
-    hash = "sha256-noE2JLbrYZmZqX3HlYRpIXwxdjErOhakvRvH4IpG7Jg=";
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
