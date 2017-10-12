From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mailnag: use wrapGAppsHook; add icon theme
Date: Thu, 12 Oct 2017 17:19:44 +0000
Message-ID: <30358.patch.923b056c1058@nixpkgs.nixlore.dev>
In-Reply-To: <30358@nixpkgs.nixlore.dev>
References: <30358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30358/commits/923b056c105817157b82b98559f53eb7a04472df
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mailreaders/mailnag/default.nix           | 20 ++++++-------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/mailnag/default.nix b/pkgs/applications/networking/mailreaders/mailnag/default.nix
index 383d1329f2fc..281bc690bad5 100644
--- a/pkgs/applications/networking/mailreaders/mailnag/default.nix
+++ b/pkgs/applications/networking/mailreaders/mailnag/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchurl, gettext, gtk3, pythonPackages
 , gdk_pixbuf, libnotify, gst_all_1
 , libgnome_keyring3, networkmanager
+, wrapGAppsHook, gnome3
 , withGnomeKeyring ? false
 , withNetworkManager ? true
 }:
@@ -18,27 +19,18 @@ pythonPackages.buildPythonApplication rec {
     gettext gtk3 gdk_pixbuf libnotify gst_all_1.gstreamer
     gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good
     gst_all_1.gst-plugins-bad
+    gnome3.defaultIconTheme
   ] ++ stdenv.lib.optional withGnomeKeyring libgnome_keyring3
     ++ stdenv.lib.optional withNetworkManager networkmanager;
 
+  nativeBuildInputs = [
+    wrapGAppsHook
+  ];
+
   propagatedBuildInputs = with pythonPackages; [
     pygobject3 dbus-python pyxdg
   ];
 
-  preFixup = ''
-    for script in mailnag mailnag-config; do
-      wrapProgram $out/bin/$script \
-        --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
-        --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
-        --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0" \
-        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$out/share"
-    done
-  '';
-
-  buildPhase = "";
-
-  installPhase = "python2 setup.py install --prefix=$out";
-
   doCheck = false;
 
   meta = with stdenv.lib; {
