From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.charset-normalizer: 3.5.2 -> 3.5.3
Date: Thu, 31 Dec 2026 01:01:20 +0000
Message-ID: <609659.patch.8a2686ba6e9e@nixpkgs.nixlore.dev>
In-Reply-To: <609659@nixpkgs.nixlore.dev>
References: <609659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609659/commits/8a2686ba6e9eeffe827f695aa5def164adeaef95
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jawah/charset_normalizer/compare/3.5.2...3.5.3

Changelog: https://github.com/jawah/charset_normalizer/blob/3.5.3/CHANGELOG.md
---
 .../python-modules/charset-normalizer/default.nix     | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/charset-normalizer/default.nix b/pkgs/development/python-modules/charset-normalizer/default.nix
index 49752d98aed2..5ead85977102 100644
--- a/pkgs/development/python-modules/charset-normalizer/default.nix
+++ b/pkgs/development/python-modules/charset-normalizer/default.nix
@@ -11,20 +11,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "charset-normalizer";
-  version = "3.5.2";
+  version = "3.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "charset_normalizer";
     tag = finalAttrs.version;
-    hash = "sha256-eBZnTT15sAc36IxF8C0/iCVBvQGC1V9gd4PD2OP6uBI=";
+    hash = "sha256-yRz/j6uAazRuVDIEE9PXCM/Nar4kSuGl2DR0OB313e0=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools>=68,<84.1" setuptools
-  '';
+  pythonRelaxBuildSystem = [
+    "setuptools"
+  ];
 
   build-system = [
     cython
