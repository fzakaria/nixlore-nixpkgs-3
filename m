From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/74] python3Packages.aiocentriconnect: use pytest 9.1
Date: Mon, 28 Dec 2026 20:14:59 +0000
Message-ID: <608646.patch.1ee37ff77f59@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/1ee37ff77f59b00c67f72e0d8129de24d47055a0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201459.Tacyh9oER_L5g9RkKddUwsurAA7aCTVz2Qkuoytrslo@z>

---
 pkgs/development/python-modules/aiocentriconnect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiocentriconnect/default.nix b/pkgs/development/python-modules/aiocentriconnect/default.nix
index d1dcd4c93e2e..9721201923b4 100644
--- a/pkgs/development/python-modules/aiocentriconnect/default.nix
+++ b/pkgs/development/python-modules/aiocentriconnect/default.nix
@@ -8,7 +8,7 @@
   backoff,
   aresponses,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest9_1CheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     aresponses
     pytest-asyncio
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   pythonImportsCheck = [ "aiocentriconnect" ];
