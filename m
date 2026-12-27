From: "Keith Pine" <keith.pine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] scantpaper: 4.0.3 -> 4.0.4
Date: Sun, 27 Dec 2026 08:58:36 +0000
Message-ID: <607963.patch.aa78625d6e0d@nixpkgs.nixlore.dev>
In-Reply-To: <607963@nixpkgs.nixlore.dev>
References: <607963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607963/commits/aa78625d6e0dfa35b285a3e9286f16dd4fdcb881
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/carygravel/scantpaper/blob/v4.0.4/changelog.md

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 18bbc8fec57a38bdd1a6430b36f85e661f030e1f)
---
 pkgs/by-name/sc/scantpaper/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
index 590785ffbf50..019b4fba8234 100644
--- a/pkgs/by-name/sc/scantpaper/package.nix
+++ b/pkgs/by-name/sc/scantpaper/package.nix
@@ -23,6 +23,7 @@
   xvfb,
   imagemagickBig,
   tesseract,
+  adwaita-icon-theme,
 }:
 
 let
@@ -42,14 +43,14 @@ let
 in
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "scantpaper";
-  version = "4.0.3";
+  version = "4.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "carygravel";
     repo = "scantpaper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sn8VvMSMyWaEWhEHQrIUlW9BXGG9dnIKwgpsUkPd74s=";
+    hash = "sha256-kr5Bwc06+B7PPFd9JLitFVB/vpC5ucjdtYz4gwCcUPY=";
   };
 
   dontWrapGApps = true;
@@ -116,6 +117,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     # This is a simplified version of what wrapGAppsHook4 does. There's no good way to compose
     # that with pytestCheckHook, though.
     export XDG_DATA_DIRS=$GSETTINGS_SCHEMAS_PATH:$XDG_DATA_DIRS
+
+    # test_document_properties_icon_resolves and test_audited_icon_names_resolve without Adwaita's symbolic icons
+    export XDG_DATA_DIRS=${adwaita-icon-theme}/share:$XDG_DATA_DIRS
   '';
 
   makeWrapperArgs = [
