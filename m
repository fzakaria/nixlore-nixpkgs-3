From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.powerfox: 3.0.0 -> 3.0.0
Date: Thu, 17 Dec 2026 08:04:29 +0000
Message-ID: <603564.patch.006ec9b9ccf6@nixpkgs.nixlore.dev>
In-Reply-To: <603564@nixpkgs.nixlore.dev>
References: <603564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603564/commits/006ec9b9ccf668793f3461dee6a54e5f2c7e2ecf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/klaasnicolaas/python-powerfox/releases/tag/v3.0.0
---
 pkgs/development/python-modules/powerfox/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/powerfox/default.nix b/pkgs/development/python-modules/powerfox/default.nix
index a7d9d0cae1f6..963b6653e757 100644
--- a/pkgs/development/python-modules/powerfox/default.nix
+++ b/pkgs/development/python-modules/powerfox/default.nix
@@ -6,7 +6,7 @@
   fetchFromGitHub,
   mashumaro,
   orjson,
-  poetry-core,
+  uv-build,
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
@@ -17,21 +17,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "powerfox";
-  version = "2.1.3";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "klaasnicolaas";
     repo = "python-powerfox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-290ZCJZk/aFGlGpSpreSMh+sXBJDw+d37sANvIBhwgg=";
+    hash = "sha256-rVDJ17hJFv4Qbw0+lOUoitv55iDiXcpHUzcmfVqTTUs=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ uv-build ];
 
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
-  ];
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
   dependencies = [
     aiohttp
