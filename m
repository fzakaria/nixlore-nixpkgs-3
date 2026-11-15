From: "Keith Pine" <keith.pine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] scantpaper: improve test coverage by enabling DE locale tests
Date: Sun, 15 Nov 2026 04:45:25 +0000
Message-ID: <588469.patch.60ed1b10e1db@nixpkgs.nixlore.dev>
In-Reply-To: <588469@nixpkgs.nixlore.dev>
References: <588469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588469/commits/60ed1b10e1dbf79b863652575c6aac87d5e14491
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sc/scantpaper/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
index 418ae7e49213..36c7bbf5a5f0 100644
--- a/pkgs/by-name/sc/scantpaper/package.nix
+++ b/pkgs/by-name/sc/scantpaper/package.nix
@@ -24,6 +24,7 @@
   imagemagickBig,
   tesseract,
   adwaita-icon-theme,
+  glibcLocales,
 }:
 
 let
@@ -40,6 +41,11 @@ let
     xdg-utils
   ];
 
+  testLocales = glibcLocales.override {
+    allLocales = false;
+    locales = [ "de_DE.UTF-8/UTF-8" ];
+  };
+
 in
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "scantpaper";
@@ -139,8 +145,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     # that with pytestCheckHook, though.
     export XDG_DATA_DIRS=$GSETTINGS_SCHEMAS_PATH:$XDG_DATA_DIRS
 
-    # test_document_properties_icon_resolves and test_audited_icon_names_resolve without Adwaita's symbolic icons
     export XDG_DATA_DIRS=${adwaita-icon-theme}/share:$XDG_DATA_DIRS
+
+    # Some tests exercise comma-decimal number handling in de_DE locale
+    export LOCALE_ARCHIVE=${testLocales}/lib/locale/locale-archive
   '';
 
   makeWrapperArgs = [
