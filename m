From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ao3downloader: 2026.7.0 -> 2026.12.0
Date: Thu, 31 Dec 2026 00:40:47 +0000
Message-ID: <609645.patch.370afda5eaa6@nixpkgs.nixlore.dev>
In-Reply-To: <609645@nixpkgs.nixlore.dev>
References: <609645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609645/commits/370afda5eaa6569a476c9e27c766fcc8d04e0523
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231004047.GSyS6osxeOY516litgjdKrMdX9r4hZuOXh_ONaO4wfo@z>

Also fixes build by moving to python 3.14, as the only remaining problem was mobi
And we already use a newer version that works with newer versions
---
 pkgs/by-name/ao/ao3downloader/package.nix | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ao/ao3downloader/package.nix b/pkgs/by-name/ao/ao3downloader/package.nix
index 95e7ca6f86fd..65280dd424e3 100644
--- a/pkgs/by-name/ao/ao3downloader/package.nix
+++ b/pkgs/by-name/ao/ao3downloader/package.nix
@@ -1,38 +1,35 @@
 {
   lib,
-  python312Packages,
+  python3Packages,
   fetchFromGitHub,
 }:
 
-# ao3downloader explicitly does not support Python 3.13 yet
-# https://github.com/nianeyna/ao3downloader/blob/f8399bb8aca276ae7359157b90afd13925c90056/pyproject.toml#L8
-python312Packages.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ao3downloader";
-  version = "2026.7.0";
+  version = "2026.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nianeyna";
     repo = "ao3downloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cyn4bWHKKfRGade8A1kAJRJzdcXCY46nGgVw5i0OUyQ=";
+    hash = "sha256-McnScjG/6NXy+JjNIpOU/ZCxntAtRgQ6Yqw+LsmaYds=";
   };
 
-  build-system = with python312Packages; [
+  build-system = with python3Packages; [
     hatchling
   ];
 
-  dependencies = with python312Packages; [
+  dependencies = with python3Packages; [
     beautifulsoup4
     mobi
-    pdfquery
+    pypdf
     requests
-    six
     tqdm
+    unidecode
   ];
 
   pythonRelaxDeps = [
-    "requests"
     # upstream is avoiding upgrade to support x86_64-darwin
     # which we no longer support anyway
     "cryptography"
@@ -42,7 +39,7 @@ python312Packages.buildPythonApplication (finalAttrs: {
     "ao3downloader"
   ];
 
-  nativeCheckInputs = with python312Packages; [
+  nativeCheckInputs = with python3Packages; [
     pytestCheckHook
     syrupy
   ];
@@ -51,7 +48,7 @@ python312Packages.buildPythonApplication (finalAttrs: {
     description = "Utility for downloading fanfiction in bulk from the Archive of Our Own";
     changelog = "https://github.com/nianeyna/ao3downloader/releases/tag/v${finalAttrs.version}";
     mainProgram = "ao3downloader";
-    homepage = "https://nianeyna.dev/ao3downloader";
+    homepage = "https://nianeyna.github.io/ao3downloader/";
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.samasaur ];
   };
