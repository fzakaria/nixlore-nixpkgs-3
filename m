From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastapi-sso: 0.23.0 -> 0.26.0
Date: Thu, 31 Dec 2026 15:08:23 +0000
Message-ID: <609857.patch.3b4a3b56ebea@nixpkgs.nixlore.dev>
In-Reply-To: <609857@nixpkgs.nixlore.dev>
References: <609857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609857/commits/3b4a3b56ebea8845d23385f7cc25276a1ead4974
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tomasvotava/fastapi-sso/releases/tag/0.26.0
---
 .../python-modules/fastapi-sso/default.nix            | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi-sso/default.nix b/pkgs/development/python-modules/fastapi-sso/default.nix
index 6b5596e81bba..f47ad1b32512 100644
--- a/pkgs/development/python-modules/fastapi-sso/default.nix
+++ b/pkgs/development/python-modules/fastapi-sso/default.nix
@@ -14,21 +14,25 @@
   pytest-asyncio,
   pytest-xdist,
   pytestCheckHook,
+  python-multipart,
+  uv-build,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "fastapi-sso";
-  version = "0.23.0";
+  version = "0.26.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tomasvotava";
     repo = "fastapi-sso";
     tag = finalAttrs.version;
-    hash = "sha256-9XAT9dL2zsnaB3QHORgcmxUSk3+QUbnu3I8z5Ry+X+g=";
+    hash = "sha256-cRHqn7OV/df2jVquBx4QT5Hhp8H82Qsxj1y9XydX640=";
   };
 
-  build-system = [ poetry-core ];
+  pythonRelaxBuildSystem = true;
+
+  build-system = [ uv-build ];
 
   dependencies = [
     fastapi
@@ -46,6 +50,7 @@ buildPythonPackage (finalAttrs: {
     pytest-cov-stub
     pytest-xdist
     pytestCheckHook
+    python-multipart
   ];
 
   pythonImportsCheck = [ "fastapi_sso" ];
