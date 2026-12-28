From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/66] python3Packages.tesla-wall-connector: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:44 +0000
Message-ID: <608646.patch.249de5a7cf82@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/249de5a7cf8293051f42cdc32f6e4f72ea2f4838
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201544.iO04Ns52V0Z3Zuw959p4NFbChE2345Tc8aEnTIGYXHE@z>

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
