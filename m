From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] paperwork: use wrapGappsHooks instead of manual wrapping
Date: Sat, 30 Nov 2019 11:59:49 +0000
Message-ID: <74732.patch.728ddc9a554f@nixpkgs.nixlore.dev>
In-Reply-To: <74732@nixpkgs.nixlore.dev>
References: <74732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74732/commits/728ddc9a554f004e12ca568be1ca9be06028142d
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/paperwork/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/office/paperwork/default.nix b/pkgs/applications/office/paperwork/default.nix
index 4a51d0b20ccd..2c273271fe85 100644
--- a/pkgs/applications/office/paperwork/default.nix
+++ b/pkgs/applications/office/paperwork/default.nix
@@ -9,6 +9,7 @@
 , xvfb_run
 , dbus
 , libnotify
+, wrapGAppsHook
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -59,6 +60,11 @@ python3Packages.buildPythonApplication rec {
   '';
 
   checkInputs = [ xvfb_run dbus.daemon ] ++ (with python3Packages; [ paperwork-backend ]);
+
+  nativeBuildInputs = [
+    wrapGAppsHook
+  ];
+
   buildInputs = [
     gnome3.adwaita-icon-theme
     libnotify
@@ -84,13 +90,6 @@ python3Packages.buildPythonApplication rec {
     setuptools
   ];
 
-  makeWrapperArgs = [
-    "--set GI_TYPELIB_PATH \"$GI_TYPELIB_PATH\""
-    "--set GDK_PIXBUF_MODULE_FILE \"$GDK_PIXBUF_MODULE_FILE\""
-    "--prefix XDG_DATA_DIRS : \"$out/share\""
-    "--suffix XDG_DATA_DIRS : \"$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH\""
-  ];
-
   meta = {
     description = "A personal document manager for scanned documents";
     homepage = https://openpaper.work/;
