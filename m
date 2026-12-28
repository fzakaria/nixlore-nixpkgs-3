From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/73] python3Packages.tesla-wall-connector: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:43 +0000
Message-ID: <608646.patch.a9f2c9ee3219@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/a9f2c9ee3219c7c6474cf26ceef6033609a5d268
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tesla-wall-connector/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tesla-wall-connector/default.nix b/pkgs/development/python-modules/tesla-wall-connector/default.nix
index 94d29ab30ef9..7561f8aba759 100644
--- a/pkgs/development/python-modules/tesla-wall-connector/default.nix
+++ b/pkgs/development/python-modules/tesla-wall-connector/default.nix
@@ -6,7 +6,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   uv-build,
 }:
 
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     aresponses
     pytest-asyncio
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   pythonImportsCheck = [ "tesla_wall_connector" ];
