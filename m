From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] python3Packages.aioaudiobookshelf: 0.1.25 -> 0.2.2
Date: Wed, 30 Sep 2026 16:36:29 +0000
Message-ID: <568727.patch.bab113872867@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/bab1138728673395fa3fea11778c24fce2cfe0c1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163629.9n8DNJHbDnRpMYtOyiGi-vT7sD5UrrTVP1XSP4SCpjk@z>

---
 .../aioaudiobookshelf/default.nix               | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aioaudiobookshelf/default.nix b/pkgs/development/python-modules/aioaudiobookshelf/default.nix
index 91bc1c68ba98..9995dfe4b109 100644
--- a/pkgs/development/python-modules/aioaudiobookshelf/default.nix
+++ b/pkgs/development/python-modules/aioaudiobookshelf/default.nix
@@ -1,23 +1,26 @@
 {
   lib,
+  aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
-  aiohttp,
   mashumaro,
+  pytest-aiohttp,
+  pytest-asyncio,
+  pytestCheckHook,
   python-socketio,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "aioaudiobookshelf";
-  version = "0.1.25";
+  version = "0.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "aioaudiobookshelf";
     tag = version;
-    hash = "sha256-i5S9rrC4Ap4RG7PEfqCiS3wNw7drlI0cvbWwm8Lx1hA=";
+    hash = "sha256-cAb8CUiIuMbBdJZqLFoLbHjTJXzS2t5/BODibHJ4XQo=";
   };
 
   build-system = [
@@ -30,6 +33,12 @@ buildPythonPackage rec {
     python-socketio
   ];
 
+  nativeCheckInputs = [
+    pytest-aiohttp
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [
     "aioaudiobookshelf"
   ];
