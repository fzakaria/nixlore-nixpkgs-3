From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ultralytics: 8.4.51 -> 8.4.271
Date: Fri, 01 Jan 2027 00:23:59 +0000
Message-ID: <609992.patch.cd2df08ebf60@nixpkgs.nixlore.dev>
In-Reply-To: <609992@nixpkgs.nixlore.dev>
References: <609992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609992/commits/cd2df08ebf602bbe0e8923db09a5ed3931bae653
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ultralytics/ultralytics/compare/v8.4.51...v8.4.271

Changelog: https://github.com/ultralytics/ultralytics/releases/tag/v8.4.271
---
 .../python-modules/ultralytics/default.nix           | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
index 35ddc003b47e..04c801e34cad 100644
--- a/pkgs/development/python-modules/ultralytics/default.nix
+++ b/pkgs/development/python-modules/ultralytics/default.nix
@@ -34,26 +34,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ultralytics";
-  version = "8.4.51";
+  version = "8.4.271";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ultralytics";
     repo = "ultralytics";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vaedx45NlFi2RbrQj16M0bAWuSz+ZlVL8Ivykp54mQU=";
+    hash = "sha256-UonRFfaaGqu9kOwJO7VvvKQvdR2/ec2iOAnP0PIODoI=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail '"setuptools>=70.0.0,<=82.0.1"' '"setuptools"'
-  '';
-
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "numpy"
-  ];
-
   dependencies = [
     lap
     matplotlib
