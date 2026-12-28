From: "alejandro-angulo" <iam@alejandr0angul0.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-roborock: 7.26.1 -> 7.41.0
Date: Mon, 28 Dec 2026 03:20:02 +0000
Message-ID: <608326.patch.7aff3769d593@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/7aff3769d593046f5c1eb68f770f13d8c91f2e9f
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Python-roborock/python-roborock/compare/v7.26.1...v7.41.0

Changelog: https://github.com/Python-roborock/python-roborock/blob/v7.41.0/CHANGELOG.md
---
 .../python-modules/python-roborock/default.nix            | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index a6c5cafe7760..8c165fb5e586 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -29,22 +29,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-roborock";
-  version = "7.26.1";
+  version = "7.41.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Python-roborock";
     repo = "python-roborock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4PHNnlFauzD8SAQ/OYTszAdH5BEjcjFBkavasSr7diI=";
+    hash = "sha256-vVMX15+lFxFlTa7DzniyrFFRtZvtehhpoeNJFN6H2o8=";
   };
 
   build-system = [ hatchling ];
 
-  pythonRelaxDeps = [
-    "pycryptodome"
-  ];
-
   dependencies = [
     aiohttp
     aiomqtt
