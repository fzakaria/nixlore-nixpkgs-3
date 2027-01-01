From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.aiosyncthing: 0.7.1 -> 0.8.0
Date: Fri, 01 Jan 2027 23:12:12 +0000
Message-ID: <610349.patch.90e60020e3f5@nixpkgs.nixlore.dev>
In-Reply-To: <610349@nixpkgs.nixlore.dev>
References: <610349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610349/commits/90e60020e3f5602ccc5fbdaca363dd177e2af289
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zhulik/aiosyncthing/releases/tag/v0.8.0
---
 .../python-modules/aiosyncthing/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiosyncthing/default.nix b/pkgs/development/python-modules/aiosyncthing/default.nix
index 742a6ea1c8e1..a5c9870d9817 100644
--- a/pkgs/development/python-modules/aiosyncthing/default.nix
+++ b/pkgs/development/python-modules/aiosyncthing/default.nix
@@ -4,29 +4,29 @@
   aioresponses,
   buildPythonPackage,
   deprecated,
-  fetchFromGitHub,
   expects,
+  fetchFromGitHub,
+  hatchling,
   pytest-asyncio,
   pytest-cov-stub,
   pytest-mock,
   pytestCheckHook,
-  setuptools,
   yarl,
 }:
 
 buildPythonPackage rec {
   pname = "aiosyncthing";
-  version = "0.7.1";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zhulik";
     repo = "aiosyncthing";
     tag = "v${version}";
-    hash = "sha256-0jx61zs6yQqAIwSOO1zCUOkoZES+K/POtIGoWzr29bI=";
+    hash = "sha256-K8a8d6Pz3GJlnv5T1hRoctQcPDMaD1ogRKN8o9OwZFQ=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [
     aiohttp
