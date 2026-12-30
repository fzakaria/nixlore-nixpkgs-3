From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opentelemetry-api: update dependencies
Date: Wed, 30 Dec 2026 23:46:59 +0000
Message-ID: <609620.patch.fe89b81b0d3f@nixpkgs.nixlore.dev>
In-Reply-To: <609620@nixpkgs.nixlore.dev>
References: <609620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609620/commits/fe89b81b0d3f113a5c67643a32adda8e654ae96e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opentelemetry-api/default.nix            | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-api/default.nix b/pkgs/development/python-modules/opentelemetry-api/default.nix
index c3af4ad016e0..ba3103a4ae53 100644
--- a/pkgs/development/python-modules/opentelemetry-api/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-api/default.nix
@@ -2,9 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  deprecated,
   hatchling,
-  importlib-metadata,
   typing-extensions,
   opentelemetry-test-utils,
   pytestCheckHook,
@@ -30,13 +28,9 @@ let
     build-system = [ hatchling ];
 
     dependencies = [
-      deprecated
-      importlib-metadata
       typing-extensions
     ];
 
-    pythonRelaxDeps = [ "importlib-metadata" ];
-
     nativeCheckInputs = [
       opentelemetry-test-utils
       pytestCheckHook
