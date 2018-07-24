From: "Yannik Sander" <me@ysndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] use wrapGAppsHook
Date: Tue, 24 Jul 2018 23:21:31 +0000
Message-ID: <44067.patch.c0611ce44bf7@nixpkgs.nixlore.dev>
In-Reply-To: <44067@nixpkgs.nixlore.dev>
References: <44067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44067/commits/c0611ce44bf7d6aa932baa95c0d4d1a2014a1680
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/atom/default.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/atom/default.nix b/pkgs/applications/editors/atom/default.nix
index 210e10592bb3..96e04ff0c175 100644
--- a/pkgs/applications/editors/atom/default.nix
+++ b/pkgs/applications/editors/atom/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, pkgs, fetchurl, makeWrapper, gvfs, gtk3, atomEnv}:
+{ stdenv, pkgs, fetchurl, makeWrapper, wrapGAppsHook, gvfs, atomEnv, gsettings_desktop_schemas, gtk3}:
 
 let
   common = pname: {version, sha256}: stdenv.mkDerivation rec {
@@ -11,7 +11,17 @@ let
       inherit sha256;
     };
 
-    nativeBuildInputs = [ makeWrapper ];
+    nativeBuildInputs = [
+      wrapGAppsHook  # Fix error: GLib-GIO-ERROR **: No GSettings schemas are installed on the system
+      gtk3  # Fix error: GLib-GIO-ERROR **: Settings schema 'org.gtk.Settings.FileChooser' is not installed
+    ];
+
+    preFixup = ''
+      gappsWrapperArgs+=(
+        --prefix "PATH" : "${gvfs}/bin" \
+        --suffix "XDG_DATA_DIRS" : "${gsettings_desktop_schemas}/share/gsettings-schemas/${gsettings_desktop_schemas.name}"
+      )
+    '';
 
     buildCommand = ''
       mkdir -p $out/usr/
@@ -23,9 +33,8 @@ let
       rm -r $out/usr/
       sed -i "s/${pname})/.${pname}-wrapped)/" $out/bin/${pname}
       # sed -i "s/'${pname}'/'.${pname}-wrapped'/" $out/bin/${pname}
-      wrapProgram $out/bin/${pname} \
-        --prefix "PATH" : "${gvfs}/bin" \
-        --suffix "XDG_DATA_DIRS" : "${gtk3}/share/gsettings-schemas/${gtk3.name}/";
+      #wrapProgram $out/bin/${pname} \
+      #  --prefix "PATH" : "${gvfs}/bin"
 
 
       fixupPhase
