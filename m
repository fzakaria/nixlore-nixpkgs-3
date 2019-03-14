From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome3.totem: Add codecs to Nautilus extension
Date: Thu, 14 Mar 2019 01:52:42 +0000
Message-ID: <57619.patch.7cd7d0e3b462@nixpkgs.nixlore.dev>
In-Reply-To: <57619@nixpkgs.nixlore.dev>
References: <57619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57619/commits/7cd7d0e3b462ddbf8e87b075c6c057076d8c738a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nautilus does not depend on multimedia codecs, therefore the GST
environment variables might not be present. When that is the case
the multimedia properties panel provided by Totem will not be able
to work. Let’s make sure the GStreamer plug-ins are loaded by hardcoding
them in the extension.
---
 pkgs/desktops/gnome-3/core/totem/default.nix    | 17 ++++++++++++++++-
 .../core/totem/nautilus-extension-codecs.patch  | 10 ++++++++++
 2 files changed, 26 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/desktops/gnome-3/core/totem/nautilus-extension-codecs.patch

diff --git a/pkgs/desktops/gnome-3/core/totem/default.nix b/pkgs/desktops/gnome-3/core/totem/default.nix
index d4a66b6c4936..26a2c95bbbec 100644
--- a/pkgs/desktops/gnome-3/core/totem/default.nix
+++ b/pkgs/desktops/gnome-3/core/totem/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, meson, ninja, intltool, gst_all_1
+{ stdenv, substituteAll, fetchurl, meson, ninja, intltool, gst_all_1
 , clutter-gtk, clutter-gst, python3Packages, shared-mime-info
 , pkgconfig, gtk3, glib, gobject-introspection, totem-pl-parser
 , wrapGAppsHook, itstool, libxml2, vala, gnome3, grilo, grilo-plugins
@@ -14,6 +14,21 @@ stdenv.mkDerivation rec {
     sha256 = "0rahkybxbmxhlmrrgrzxny1xm7wycx7ib4blxp1i2l1q3i8s84b0";
   };
 
+  patches = [
+    # Make codecs available in Nautilus plug-in
+    # https://github.com/NixOS/nixpkgs/issues/53631
+    (substituteAll {
+      src = ./nautilus-extension-codecs.patch;
+      load_plugins = stdenv.lib.concatMapStrings (plugin: ''gst_registry_scan_path(gst_registry_get(), "${plugin}/lib/gstreamer-1.0");'') (with gst_all_1; [
+        gst-plugins-base
+        gst-plugins-good
+        gst-plugins-bad
+        gst-plugins-ugly
+        gst-libav
+      ]);
+    })
+  ];
+
   doCheck = true;
 
   NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
diff --git a/pkgs/desktops/gnome-3/core/totem/nautilus-extension-codecs.patch b/pkgs/desktops/gnome-3/core/totem/nautilus-extension-codecs.patch
new file mode 100644
index 000000000000..267dca734fce
--- /dev/null
+++ b/pkgs/desktops/gnome-3/core/totem/nautilus-extension-codecs.patch
@@ -0,0 +1,10 @@
+--- a/src/totem-properties-main.c
++++ b/src/totem-properties-main.c
+@@ -109,6 +109,7 @@
+ 	/* okay, make the page, init'ing the backend first if necessary */
+ 	if (backend_inited == FALSE) {
+ 		gst_init (NULL, NULL);
++		@load_plugins@
+ 		backend_inited = TRUE;
+ 	}
+ 
