From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ultralytics-thop: 2.0.19 -> 2.2.7
Date: Fri, 01 Jan 2027 00:23:59 +0000
Message-ID: <609992.patch.a4e56896bed7@nixpkgs.nixlore.dev>
In-Reply-To: <609992@nixpkgs.nixlore.dev>
References: <609992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609992/commits/a4e56896bed76b709e6a87c185d4cd2acf6ba044
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ultralytics/thop/compare/v2.0.19...v2.2.7

Changelog: https://github.com/ultralytics/thop/releases/tag/v2.2.7

Assisted-by: Antigravity (Gemini Neon)
---
 .../development/python-modules/ultralytics-thop/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ultralytics-thop/default.nix b/pkgs/development/python-modules/ultralytics-thop/default.nix
index 55d7601dedea..7dca65660294 100644
--- a/pkgs/development/python-modules/ultralytics-thop/default.nix
+++ b/pkgs/development/python-modules/ultralytics-thop/default.nix
@@ -7,7 +7,6 @@
   setuptools,
 
   # dependencies
-  numpy,
   torch,
 
   # tests
@@ -16,20 +15,19 @@
 
 buildPythonPackage rec {
   pname = "ultralytics-thop";
-  version = "2.0.19";
+  version = "2.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ultralytics";
     repo = "thop";
     tag = "v${version}";
-    hash = "sha256-icBfJagsK2DabMC8xgWNT1o3EdDGL+U2UyIf/LfugYc=";
+    hash = "sha256-7zJHprqARG9hV+V+i1bkVxGvh7U7sKLgCcdLQoAzWRE=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    numpy
     torch
   ];
 
