From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.typecode: 30.2.0 -> 31.0.0
Date: Thu, 31 Dec 2026 13:29:11 +0000
Message-ID: <609829.patch.f557c0172942@nixpkgs.nixlore.dev>
In-Reply-To: <609829@nixpkgs.nixlore.dev>
References: <609829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609829/commits/f557c01729424780368f321b8818eb77b5f4ee92
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/typecode/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/typecode/default.nix b/pkgs/development/python-modules/typecode/default.nix
index bb5cd4e63a90..026b195dd477 100644
--- a/pkgs/development/python-modules/typecode/default.nix
+++ b/pkgs/development/python-modules/typecode/default.nix
@@ -8,7 +8,6 @@
   pdfminer-six,
   commoncode,
   plugincode,
-  binaryornot,
   typecode-libmagic,
   pytestCheckHook,
   pytest-xdist,
@@ -16,18 +15,22 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "typecode";
-  version = "30.2.0";
+  version = "31.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aboutcode-org";
     repo = "typecode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+7Yu2t++4PaF8yT+kKgo5MP6lbr8CXkjo5/4KMrApZY=";
+    hash = "sha256-SMlHNBRnqKfQLv62EsyJ9P9ZexAp/Drexz+iCecXtvA=";
   };
 
   dontConfigure = true;
 
+  pythonRelaxDeps = [
+    "pluggy"
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
@@ -38,7 +41,6 @@ buildPythonPackage (finalAttrs: {
     pdfminer-six
     commoncode
     plugincode
-    binaryornot
     typecode-libmagic
   ];
 
