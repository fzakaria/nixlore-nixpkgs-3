From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ocrmypdf: 17.15.1 -> 17.16.0
Date: Fri, 25 Dec 2026 20:36:23 +0000
Message-ID: <607371.patch.879306cd1bac@nixpkgs.nixlore.dev>
In-Reply-To: <607371@nixpkgs.nixlore.dev>
References: <607371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607371/commits/879306cd1bac8bdd8a16eb5f5b5acbea465e48dc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ocrmypdf/OCRmyPDF/compare/v17.15.1...v17.16.0

Changelog: https://github.com/ocrmypdf/OCRmyPDF/blob/v17.16.0/docs/releasenotes/version17.md
---
 pkgs/development/python-modules/ocrmypdf/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/ocrmypdf/default.nix b/pkgs/development/python-modules/ocrmypdf/default.nix
index bef18ca228d1..0e7830f8647b 100644
--- a/pkgs/development/python-modules/ocrmypdf/default.nix
+++ b/pkgs/development/python-modules/ocrmypdf/default.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   fpdf2,
   ghostscript_headless,
-  hatch-vcs,
   hatchling,
   hypothesis,
   img2pdf,
@@ -39,20 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ocrmypdf";
-  version = "17.15.1";
+  version = "17.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ocrmypdf";
     repo = "OCRmyPDF";
     tag = "v${finalAttrs.version}";
-    # The content of .git_archival.txt is substituted upon tarball creation,
-    # which creates indeterminism if master no longer points to the tag.
-    # See https://github.com/ocrmypdf/OCRmyPDF/issues/841
-    postFetch = ''
-      rm "$out/.git_archival.txt"
-    '';
-    hash = "sha256-B2S8ZhECLowjdvXo+a/9buuc2kS5Hu1pJi9IWEE+NG4=";
+    hash = "sha256-H+mXJmUQTALZJUA0UMSMJWiY+DVTg0bS/+Ybu3dKQ+A=";
   };
 
   patches = [
@@ -66,7 +59,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   build-system = [
-    hatch-vcs
     hatchling
   ];
 
