From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahoviewer: init at 1.4.6
Date: Sun, 06 Mar 2016 13:42:40 +0000
Message-ID: <13667.c192890330@nixpkgs.nixlore.dev>
In-Reply-To: <13667@nixpkgs.nixlore.dev>
References: <13667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13667#issuecomment-192890330
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, compiled and ran. One thing that you might want to fix before we merge this is this error on startup:

```
(ahoviewer:22496): glibmm-CRITICAL **: 
unhandled exception (type Glib::Error) in signal handler:
domain: gdk-pixbuf-error-quark
code  : 3
what  : Image type 'svg' is not supported
```

You can fix this by adding `librsvg` to build inputs and setting yet another environment variable:

```
diff --git a/pkgs/applications/graphics/ahoviewer/default.nix b/pkgs/applications/graphics/ahoviewer/default.nix
index ed00511..6ce757b 100644
--- a/pkgs/applications/graphics/ahoviewer/default.nix
+++ b/pkgs/applications/graphics/ahoviewer/default.nix
@@ -1,5 +1,5 @@
 { stdenv, pkgs, fetchurl, fetchFromGitHub, pkgconfig, libconfig, 
-  gtkmm, glibmm, libxml2, libsecret, curl, unrar, libzip, 
+  gtkmm, glibmm, libxml2, libsecret, curl, unrar, libzip, librsvg,
   gst_all_1, autoreconfHook, makeWrapper }:
 stdenv.mkDerivation {
   name = "ahoviewer-1.4.6";
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
   enableParallelBuilding = true; 
   nativeBuildInputs = [ autoreconfHook pkgconfig makeWrapper ];
   buildInputs = [ glibmm libconfig gtkmm glibmm libxml2 
-                  libsecret curl unrar libzip 
+                  libsecret curl unrar libzip librsvg
                   gst_all_1.gstreamer
                   gst_all_1.gst-plugins-good 
                   gst_all_1.gst-plugins-bad 
@@ -21,7 +21,8 @@ stdenv.mkDerivation {
   postPatch = ''patchShebangs version.sh'';
   postInstall = ''
     wrapProgram $out/bin/ahoviewer \
-    --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
+    --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0" \
+    --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
   '';
   meta = {
     homepage = "https://github.com/ahodesuka/ahoviewer";
```
