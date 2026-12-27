From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.pikepdf: 10.18.4 -> 10.18.5
Date: Sun, 27 Dec 2026 00:45:10 +0000
Message-ID: <607833.patch.1dc530e58e77@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/1dc530e58e779bae0cf7d8f2a75f997f53adc7b5
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pikepdf/pikepdf/compare/v10.18.4...v10.18.5

Changelog: https://github.com/pikepdf/pikepdf/blob/v10.18.5/docs/releasenotes/version10.md
---
 .../python-modules/pikepdf/default.nix         | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
index 481427db7346..db94de0ff9fd 100644
--- a/pkgs/development/python-modules/pikepdf/default.nix
+++ b/pkgs/development/python-modules/pikepdf/default.nix
@@ -5,7 +5,6 @@
   clang-tools,
   cmake,
   fetchFromGitHub,
-  fetchpatch,
   fonttools,
   hypothesis,
   jbig2dec,
@@ -27,30 +26,17 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pikepdf";
-  version = "10.18.4";
+  version = "10.18.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pikepdf";
     repo = "pikepdf";
     tag = "v${finalAttrs.version}";
-    # The content of .git_archival.txt is substituted upon tarball creation,
-    # which creates indeterminism if master no longer points to the tag.
-    # See https://github.com/jbarlow83/OCRmyPDF/issues/841
-    postFetch = ''
-      rm "$out/.git_archival.txt"
-    '';
-    hash = "sha256-X2M9ph3UbdrAvIxW2nec2PIbFQzPESvNLZgtIMsl/K4=";
+    hash = "sha256-defwSQATdbyiPV0HLHtF2sH9OIoffvLC9zf/NJKbNMc=";
   };
 
   patches = [
-    # https://github.com/pikepdf/pikepdf/issues/773
-    (fetchpatch {
-      name = "qpdf-12.4.3-compat.patch";
-      url = "https://github.com/pikepdf/pikepdf/commit/e4424cf7975fc407f4c5baaae6e55d62d11cc3d2.patch";
-      excludes = [ "docs/releasenotes/version10.md" ];
-      hash = "sha256-r4v2FF/BDgigpV947hYXky0LIn7HaHKghObux/mdpLA=";
-    })
     (replaceVars ./paths.patch {
       jbig2dec = lib.getExe' jbig2dec "jbig2dec";
       mutool =
