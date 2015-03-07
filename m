From: "blueyed" <blueyed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",
Date: Sat, 07 Mar 2015 17:41:45 +0000
Message-ID: <6698.c77700276@nixpkgs.nixlore.dev>
In-Reply-To: <6698@nixpkgs.nixlore.dev>
References: <6698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6698#issuecomment-77700276
X-GitHub-Login: blueyed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch makes Firefox pick up the theme engine's path.

This is probably not the correct approach, but maybe in the right direction?

```
diff --git i/pkgs/misc/themes/gtk2/gtk-engine-murrine/default.nix w/pkgs/misc/themes/gtk2/gtk-engine-murrine/default.nix
index 81609ef..9eab270 100644
--- i/pkgs/misc/themes/gtk2/gtk-engine-murrine/default.nix
+++ w/pkgs/misc/themes/gtk2/gtk-engine-murrine/default.nix
@@ -10,6 +10,11 @@ stdenv.mkDerivation {

   buildInputs = [ pkgconfig intltool gtk2 ];

+  # For pkgs/applications/networking/browsers/firefox/wrapper.nix.
+  passthru = {
+    gtkModule = "/lib/gtk-2.0/";
+  };
+
   meta = {
     description = "A very flexible theme engine";
     license = stdenv.lib.licenses.lgpl3;
diff --git i/pkgs/top-level/all-packages.nix w/pkgs/top-level/all-packages.nix
index 04a592a..0c11971 100644
--- i/pkgs/top-level/all-packages.nix
+++ w/pkgs/top-level/all-packages.nix
@@ -11628,7 +11628,7 @@ let
       libs = [ gstreamer gst_plugins_base ] ++ lib.optionals (cfg.enableQuakeLive or false)
              (with xlibs; [ stdenv.cc libX11 libXxf86dga libXxf86vm libXext libXt alsaLib zlib ]);
       gst_plugins = [ gst_plugins_base gst_plugins_good gst_plugins_bad gst_plugins_ugly gst_ffmpeg ];
-      gtk_modules = [ libcanberra ];
+      gtk_modules = [ libcanberra gtk-engine-murrine ];
     };

   retroArchCores =
```
