From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bring-api: 1.1.2 -> 1.2.0
Date: Thu, 17 Dec 2026 08:35:01 +0000
Message-ID: <603579.patch.f66d10f591bc@nixpkgs.nixlore.dev>
In-Reply-To: <603579@nixpkgs.nixlore.dev>
References: <603579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603579/commits/f66d10f591bc5b5ebed19f486d3a767689397ee4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/miaucl/bring-api/releases/tag/1.2.0
---
 pkgs/development/python-modules/bring-api/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bring-api/default.nix b/pkgs/development/python-modules/bring-api/default.nix
index 45199e954cef..db7e4cd88a9e 100644
--- a/pkgs/development/python-modules/bring-api/default.nix
+++ b/pkgs/development/python-modules/bring-api/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   mashumaro,
   orjson,
+  paho-mqtt,
   pytest-asyncio,
   pytestCheckHook,
   python-dotenv,
@@ -15,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bring-api";
-  version = "1.1.2";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "miaucl";
     repo = "bring-api";
     tag = finalAttrs.version;
-    hash = "sha256-EwOb+AkjpJSpINFmfWNDqRPF7MDpwDa0LK3LFj7U/sY=";
+    hash = "sha256-TJXnJkJNSIYSqw2tcmbS4J6OgACuiyn9b7tO8AJYYAk=";
   };
 
   build-system = [ setuptools ];
@@ -30,6 +31,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiohttp
     mashumaro
+    paho-mqtt
     orjson
   ];
 
