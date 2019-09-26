From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] piper: 0.2.903 -> 0.3
Date: Thu, 26 Sep 2019 14:43:42 +0000
Message-ID: <69536.patch.aebfebc89df7@nixpkgs.nixlore.dev>
In-Reply-To: <69536@nixpkgs.nixlore.dev>
References: <69536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69536/commits/aebfebc89df78cb132f60d34c28f5650e6a16b23
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/piper/default.nix | 26 ++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/piper/default.nix b/pkgs/os-specific/linux/piper/default.nix
index e177b284bbda..ac15e7648689 100644
--- a/pkgs/os-specific/linux/piper/default.nix
+++ b/pkgs/os-specific/linux/piper/default.nix
@@ -1,10 +1,10 @@
 { stdenv, meson, ninja, pkgconfig, gettext, fetchFromGitHub, python3
-, wrapGAppsHook, gtk3, glib, desktop-file-utils, appstream-glib, gnome3
-, gobject-introspection }:
+, wrapGAppsHook, gtk3, glib, desktop-file-utils, appstream-glib, gnome3, pango
+, gobject-introspection, libratbag }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "piper";
-  version = "0.2.903";
+  version = "0.3";
 
   format = "other";
 
@@ -12,21 +12,31 @@ python3.pkgs.buildPythonApplication rec {
     owner  = "libratbag";
     repo   = "piper";
     rev    =  version;
-    sha256 = "0zh4lm074x5gwvx663bapdyv8lf84yjwfg8cpf77rszyja1hx13a";
+    sha256 = "1vz7blhx6qsfrk5znwr0fj1k8vahnlaz6rn7ifcgxmq398mmz8z7";
   };
 
-  nativeBuildInputs = [ meson ninja gettext pkgconfig wrapGAppsHook desktop-file-utils appstream-glib gobject-introspection ];
-  buildInputs = [ gtk3 glib gnome3.adwaita-icon-theme python3 ];
-  propagatedBuildInputs = with python3.pkgs; [ lxml evdev pygobject3 ];
+  # gobject-introspection needs to be in both buildInputs and nativeBuildInputs
+  # https://github.com/NixOS/nixpkgs/issues/56943#issuecomment-470600145
+  nativeBuildInputs = [
+    meson ninja gettext pkgconfig wrapGAppsHook desktop-file-utils appstream-glib gobject-introspection
+  ];
+
+  buildInputs = [
+    gtk3 glib gnome3.adwaita-icon-theme libratbag pango python3 gobject-introspection
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [ lxml evdev pango pygobject3 ];
 
   postPatch = ''
     chmod +x meson_install.sh # patchShebangs requires executable file
     patchShebangs meson_install.sh
+    substituteInPlace meson.build \
+      --replace "find_program('ratbagd'" "find_program('${libratbag}/bin/ratbagd'"
   '';
 
   meta = with stdenv.lib; {
     description = "GTK frontend for ratbagd mouse config daemon";
-    homepage    = https://github.com/libratbag/piper;
+    homepage    = "https://github.com/libratbag/piper";
     license     = licenses.gpl2;
     maintainers = with maintainers; [ mvnetbiz ];
     platforms   = platforms.linux;
