From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] gtk: reorganize
Date: Wed, 16 Oct 2019 09:19:54 +0000
Message-ID: <71221.patch.082b0b2619e7@nixpkgs.nixlore.dev>
In-Reply-To: <71221@nixpkgs.nixlore.dev>
References: <71221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71221/commits/082b0b2619e7e6bae609d200dd398eabb02eccb8
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This directory was mess of patches and hooks.
Have a patches dir and a setup-hooks dir.
---
 ...build-Fix-path-handling-in-pkgconfig.patch | 30 --------------
 .../libraries/gtk/2.0-darwin-x11.patch        | 22 ----------
 .../libraries/gtk/2.0-immodules.cache.patch   | 27 -------------
 pkgs/development/libraries/gtk/2.x.nix        | 10 ++---
 .../libraries/gtk/3.0-darwin-x11.patch        | 28 -------------
 .../libraries/gtk/3.0-immodules.cache.patch   | 27 -------------
 pkgs/development/libraries/gtk/3.x.nix        | 10 ++---
 .../libraries/gtk/drop-icon-theme-cache.sh    | 19 ---------
 .../gtk/gtk2-clean-immodules-cache.sh         | 12 ------
 .../libraries/gtk/gtk2-theme-paths.patch      | 40 -------------------
 .../gtk/gtk3-clean-immodules-cache.sh         | 11 -----
 .../gtk/hooks/drop-icon-theme-cache.sh        | 19 +++++++++
 .../gtk/hooks/gtk2-clean-immodules-cache.sh   | 12 ++++++
 .../gtk/hooks/gtk3-clean-immodules-cache.sh   | 11 +++++
 ...build-Fix-path-handling-in-pkgconfig.patch | 30 ++++++++++++++
 .../gtk/patches/2.0-darwin-x11.patch          | 22 ++++++++++
 .../gtk/patches/2.0-immodules.cache.patch     | 27 +++++++++++++
 .../gtk/patches/3.0-darwin-x11.patch          | 28 +++++++++++++
 .../gtk/patches/3.0-immodules.cache.patch     | 27 +++++++++++++
 .../gtk/patches/gtk2-theme-paths.patch        | 40 +++++++++++++++++++
 20 files changed, 226 insertions(+), 226 deletions(-)
 delete mode 100644 pkgs/development/libraries/gtk/01-build-Fix-path-handling-in-pkgconfig.patch
 delete mode 100644 pkgs/development/libraries/gtk/2.0-darwin-x11.patch
 delete mode 100644 pkgs/development/libraries/gtk/2.0-immodules.cache.patch
 delete mode 100644 pkgs/development/libraries/gtk/3.0-darwin-x11.patch
 delete mode 100644 pkgs/development/libraries/gtk/3.0-immodules.cache.patch
 delete mode 100644 pkgs/development/libraries/gtk/drop-icon-theme-cache.sh
 delete mode 100644 pkgs/development/libraries/gtk/gtk2-clean-immodules-cache.sh
 delete mode 100644 pkgs/development/libraries/gtk/gtk2-theme-paths.patch
 delete mode 100644 pkgs/development/libraries/gtk/gtk3-clean-immodules-cache.sh
 create mode 100644 pkgs/development/libraries/gtk/hooks/drop-icon-theme-cache.sh
 create mode 100644 pkgs/development/libraries/gtk/hooks/gtk2-clean-immodules-cache.sh
 create mode 100644 pkgs/development/libraries/gtk/hooks/gtk3-clean-immodules-cache.sh
 create mode 100644 pkgs/development/libraries/gtk/patches/01-build-Fix-path-handling-in-pkgconfig.patch
 create mode 100644 pkgs/development/libraries/gtk/patches/2.0-darwin-x11.patch
 create mode 100644 pkgs/development/libraries/gtk/patches/2.0-immodules.cache.patch
 create mode 100644 pkgs/development/libraries/gtk/patches/3.0-darwin-x11.patch
 create mode 100644 pkgs/development/libraries/gtk/patches/3.0-immodules.cache.patch
 create mode 100644 pkgs/development/libraries/gtk/patches/gtk2-theme-paths.patch

diff --git a/pkgs/development/libraries/gtk/01-build-Fix-path-handling-in-pkgconfig.patch b/pkgs/development/libraries/gtk/01-build-Fix-path-handling-in-pkgconfig.patch
deleted file mode 100644
index ec69a12514fe..000000000000
--- a/pkgs/development/libraries/gtk/01-build-Fix-path-handling-in-pkgconfig.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-From 7b692e618c4183a51af3d3b0037f106c4fec2355 Mon Sep 17 00:00:00 2001
-From: worldofpeace <worldofpeace@protonmail.ch>
-Date: Fri, 19 Jul 2019 13:32:57 -0400
-Subject: [PATCH] build: Fix path handling in pkgconfig
-
----
- meson.build | 6 +++---
- 1 file changed, 3 insertions(+), 3 deletions(-)
-
-diff --git a/meson.build b/meson.build
-index 36913b3f04..161b378ba5 100644
---- a/meson.build
-+++ b/meson.build
-@@ -834,10 +834,10 @@ configure_file(input: 'config.h.meson',
- # pkg-config files - bit of a mess all of this
- pkgconf = configuration_data()
- 
--pkgconf.set('prefix', get_option('prefix'))
-+pkgconf.set('prefix', gtk_prefix)
- pkgconf.set('exec_prefix', '${prefix}')
--pkgconf.set('libdir', '${prefix}/@0@'.format(get_option('libdir')))
--pkgconf.set('includedir', '${prefix}/@0@'.format(get_option('includedir')))
-+pkgconf.set('libdir', gtk_libdir)
-+pkgconf.set('includedir', join_paths('${prefix}', gtk_includedir))
- pkgconf.set('GTK_API_VERSION', gtk_api_version)
- pkgconf.set('VERSION', meson.project_version())
- pkgconf.set('GTK_BINARY_VERSION', gtk_binary_version)
--- 
-2.22.0
-
diff --git a/pkgs/development/libraries/gtk/2.0-darwin-x11.patch b/pkgs/development/libraries/gtk/2.0-darwin-x11.patch
deleted file mode 100644
index 9725cfb84260..000000000000
--- a/pkgs/development/libraries/gtk/2.0-darwin-x11.patch
+++ /dev/null
@@ -1,22 +0,0 @@
---- a/gdk/x11/gdkapplaunchcontext-x11.c
-+++ b/gdk/x11/gdkapplaunchcontext-x11.c
-@@ -26,7 +26,6 @@
- #include <unistd.h>
- 
- #include <glib.h>
--#include <gio/gdesktopappinfo.h>
- 
- #include "gdkx.h"
- #include "gdkapplaunchcontext.h"
-@@ -363,10 +362,7 @@
-   else
-     workspace_str = NULL;
- 
--  if (G_IS_DESKTOP_APP_INFO (info))
--    application_id = g_desktop_app_info_get_filename (G_DESKTOP_APP_INFO (info));
--  else
--    application_id = NULL;
-+  application_id = NULL;
- 
-   startup_id = g_strdup_printf ("%s-%lu-%s-%s-%d_TIME%lu",
-                                 g_get_prgname (),
diff --git a/pkgs/development/libraries/gtk/2.0-immodules.cache.patch b/pkgs/development/libraries/gtk/2.0-immodules.cache.patch
deleted file mode 100644
index 1b8231756e71..000000000000
--- a/pkgs/development/libraries/gtk/2.0-immodules.cache.patch
+++ /dev/null
@@ -1,27 +0,0 @@
---- a/gtk/gtkrc.c	2014-09-30 05:02:17.000000000 +0900
-+++ b/gtk/gtkrc.c	2016-04-09 17:39:51.363288355 +0900
-@@ -445,5 +445,23 @@
-   if (var)
-     result = g_strdup (var);
- 
-+  // check NIX_PROFILES paths.
-+  const gchar *nixProfilesEnv = g_getenv ("NIX_PROFILES");
-+  gchar *cachePath;
-+  guint i;
-+
-+  if(nixProfilesEnv && !result){
-+    gchar **paths = g_strsplit(nixProfilesEnv, " ", -1);
-+    for (i = 0; paths[i] != NULL; i++){
-+      cachePath = g_build_filename(paths[i], "etc", "gtk-2.0", "immodules.cache", NULL);
-+      if( g_file_test( cachePath, G_FILE_TEST_EXISTS) ){
-+        if(result) g_free(result);
-+        result = g_strdup(cachePath);
-+      }
-+      g_free(cachePath);
-+    }
-+    g_strfreev(paths);
-+  }
-+
-   if (!result)
-     {
-
diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
index 8bef9d92f5fa..4286d6a73fb7 100644
--- a/pkgs/development/libraries/gtk/2.x.nix
+++ b/pkgs/development/libraries/gtk/2.x.nix
@@ -26,21 +26,21 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   setupHooks =  [
-    ./gtk2-clean-immodules-cache.sh
-    ./drop-icon-theme-cache.sh
+    ./hooks/gtk2-clean-immodules-cache.sh
+    ./hooks/drop-icon-theme-cache.sh
   ];
 
   nativeBuildInputs = [ setupHooks perl pkgconfig gettext gobject-introspection ];
 
   patches = [
-    ./2.0-immodules.cache.patch
-    ./gtk2-theme-paths.patch
+    ./patches/2.0-immodules.cache.patch
+    ./patches/gtk2-theme-paths.patch
   ] ++ optionals stdenv.isDarwin [
     (fetchpatch {
       url = https://bug557780.bugzilla-attachments.gnome.org/attachment.cgi?id=306776;
       sha256 = "0sp8f1r5c4j2nlnbqgv7s7nxa4cfwigvm033hvhb1ld652pjag4r";
     })
-    ./2.0-darwin-x11.patch
+    ./patches/2.0-darwin-x11.patch
   ];
 
   propagatedBuildInputs = with xorg;
diff --git a/pkgs/development/libraries/gtk/3.0-darwin-x11.patch b/pkgs/development/libraries/gtk/3.0-darwin-x11.patch
deleted file mode 100644
index 86631634b5bd..000000000000
--- a/pkgs/development/libraries/gtk/3.0-darwin-x11.patch
+++ /dev/null
@@ -1,28 +0,0 @@
---- a/gdk/x11/gdkapplaunchcontext-x11.c
-+++ b/gdk/x11/gdkapplaunchcontext-x11.c
-@@ -27,7 +27,9 @@
- #include "gdkprivate-x11.h"
- 
- #include <glib.h>
-+#if defined(HAVE_GIO_UNIX) && !defined(__APPLE__)
- #include <gio/gdesktopappinfo.h>
-+#endif
- 
- #include <string.h>
- #include <unistd.h>
-@@ -352,10 +354,15 @@
-   else
-     workspace_str = NULL;
- 
-+#if defined(HAVE_GIO_UNIX) && !defined(__APPLE__)
-   if (G_IS_DESKTOP_APP_INFO (info))
-     application_id = g_desktop_app_info_get_filename (G_DESKTOP_APP_INFO (info));
-   else
-     application_id = NULL;
-+#else
-+  application_id = NULL;
-+#warning Please add support for creating AppInfo from id for your OS
-+#endif
- 
-   startup_id = g_strdup_printf ("%s-%lu-%s-%s-%d_TIME%lu",
-                                 g_get_prgname (),
diff --git a/pkgs/development/libraries/gtk/3.0-immodules.cache.patch b/pkgs/development/libraries/gtk/3.0-immodules.cache.patch
deleted file mode 100644
index bbe5f28dbd3e..000000000000
--- a/pkgs/development/libraries/gtk/3.0-immodules.cache.patch
+++ /dev/null
@@ -1,27 +0,0 @@
---- a/gtk/deprecated/gtkrc.c	2016-04-02 18:43:08.401663112 +0900
-+++ b/gtk/deprecated/gtkrc.c	2016-04-02 18:29:19.927608592 +0900
-@@ -774,5 +774,23 @@
-   if (var)
-     result = g_strdup (var);
- 
-+  // check NIX_PROFILES paths.
-+  const gchar *nixProfilesEnv = g_getenv ("NIX_PROFILES");
-+  gchar *cachePath;
-+  guint i;
-+
-+  if(nixProfilesEnv && !result){
-+    gchar **paths = g_strsplit(nixProfilesEnv, " ", -1);
-+    for (i = 0; paths[i] != NULL; i++){
-+      cachePath = g_build_filename(paths[i], "etc", "gtk-3.0", "immodules.cache", NULL);
-+      if( g_file_test( cachePath, G_FILE_TEST_EXISTS) ){
-+        if(result) g_free(result);
-+        result = g_strdup(cachePath);
-+      }
-+      g_free(cachePath);
-+    }
-+    g_strfreev(paths);
-+  }
-+
-   if (!result)
-     {
- 
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index 4a7cf07d2e62..0e4fddaa010f 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -50,8 +50,8 @@ stdenv.mkDerivation rec {
   outputBin = "dev";
 
   setupHooks = [
-    ./gtk3-clean-immodules-cache.sh
-    ./drop-icon-theme-cache.sh
+    ./hooks/gtk3-clean-immodules-cache.sh
+    ./hooks/drop-icon-theme-cache.sh
   ];
 
   src = fetchurl {
@@ -60,19 +60,19 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    ./3.0-immodules.cache.patch
+    ./patches/3.0-immodules.cache.patch
     (fetchpatch {
       name = "Xft-setting-fallback-compute-DPI-properly.patch";
       url = "https://bug757142.bugzilla-attachments.gnome.org/attachment.cgi?id=344123";
       sha256 = "0g6fhqcv8spfy3mfmxpyji93k8d4p4q4fz1v9a1c1cgcwkz41d7p";
     })
     # https://gitlab.gnome.org/GNOME/gtk/merge_requests/1002
-    ./01-build-Fix-path-handling-in-pkgconfig.patch
+    ./patches/01-build-Fix-path-handling-in-pkgconfig.patch
   ] ++ optionals stdenv.isDarwin [
     # X11 module requires <gio/gdesktopappinfo.h> which is not installed on Darwin
     # let’s drop that dependency in similar way to how other parts of the library do it
     # e.g. https://gitlab.gnome.org/GNOME/gtk/blob/3.24.4/gtk/gtk-launch.c#L31-33
-    ./3.0-darwin-x11.patch
+    ./patches/3.0-darwin-x11.patch
   ];
 
   mesonFlags = [
diff --git a/pkgs/development/libraries/gtk/drop-icon-theme-cache.sh b/pkgs/development/libraries/gtk/drop-icon-theme-cache.sh
deleted file mode 100644
index 8f2cb8a334ae..000000000000
--- a/pkgs/development/libraries/gtk/drop-icon-theme-cache.sh
+++ /dev/null
@@ -1,19 +0,0 @@
-# shellcheck shell=bash
-
-# Packages often run gtk-update-icon-cache to include their icons in themes’ icon cache.
-# However, since each package is installed to its own prefix, the files will only collide.
-dropIconThemeCache() {
-    if [[ -z "${dontDropIconThemeCache:-}" ]]; then
-        local icondir="${out:?}/share/icons"
-        if [[ -d "${icondir}" ]]; then
-            # App icons are supposed to go to hicolor theme, since it is a fallback theme as per [icon-theme-spec], but some might still choose to install stylized icons to other themes.
-            find "${icondir}" -name 'icon-theme.cache' -print0 \
-              | while IFS= read -r -d '' file; do
-                echo "Removing ${file}"
-                rm -f "${file}"
-            done
-        fi
-    fi
-}
-
-preFixupPhases="$preFixupPhases dropIconThemeCache"
diff --git a/pkgs/development/libraries/gtk/gtk2-clean-immodules-cache.sh b/pkgs/development/libraries/gtk/gtk2-clean-immodules-cache.sh
deleted file mode 100644
index dde991fd27cd..000000000000
--- a/pkgs/development/libraries/gtk/gtk2-clean-immodules-cache.sh
+++ /dev/null
@@ -1,12 +0,0 @@
-# shellcheck shell=bash
-
-fixupOutputHooks+=(_gtk2CleanComments)
-
-# Clean comments that link to generator of the file
-_gtk2CleanComments() {
-    local f="${prefix:?}/lib/gtk-2.0/2.10.0/immodules.cache"
-    if [ -f "$f" ]; then
-        sed 's|Created by .*bin/gtk-query-|Created by bin/gtk-query-|' -i "$f"
-    fi
-}
-
diff --git a/pkgs/development/libraries/gtk/gtk2-theme-paths.patch b/pkgs/development/libraries/gtk/gtk2-theme-paths.patch
deleted file mode 100644
index edd69b078076..000000000000
--- a/pkgs/development/libraries/gtk/gtk2-theme-paths.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-Subject: [PATCHv2] gtk: Patch GTK+ to look for themes in profiles.
-To: guix-devel@gnu.org
-Date: Sun, 13 Mar 2016 15:17:37 +1100
-Url: https://lists.gnu.org/archive/html/guix-devel/2016-03/msg00492.html
-
-diff -Naur gtk+-2.24.28.new/gtk/gtkrc.c gtk+-2.24.28/gtk/gtkrc.c
---- gtk+-2.24.28.new/gtk/gtkrc.c	2016-03-13 10:31:14.413644362 +1100
-+++ gtk+-2.24.28/gtk/gtkrc.c	2016-03-13 12:51:34.723398423 +1100
-@@ -808,6 +808,8 @@
-   gchar *path = NULL;
-   const gchar *home_dir;
-   gchar *subpath;
-+  const gchar * const *xdg_data_dirs;
-+  gint i;
- 
-   if (type)
-     subpath = g_strconcat ("gtk-2.0-", type,
-@@ -830,6 +832,22 @@
-     }
- 
-   if (!path)
-+    {
-+      xdg_data_dirs = g_get_system_data_dirs ();
-+      for (i = 0; xdg_data_dirs[i]; i++)
-+        {
-+          path = g_build_filename (xdg_data_dirs[i], "themes", name, subpath, NULL);
-+          if (g_file_test (path, G_FILE_TEST_EXISTS))
-+            break;
-+          else
-+            {
-+              g_free (path);
-+              path = NULL;
-+            }
-+        }
-+    }
-+
-+  if (!path)
-     {
-       gchar *theme_dir = gtk_rc_get_theme_dir ();
-       path = g_build_filename (theme_dir, name, subpath, NULL);
diff --git a/pkgs/development/libraries/gtk/gtk3-clean-immodules-cache.sh b/pkgs/development/libraries/gtk/gtk3-clean-immodules-cache.sh
deleted file mode 100644
index d2d5287831a0..000000000000
--- a/pkgs/development/libraries/gtk/gtk3-clean-immodules-cache.sh
+++ /dev/null
@@ -1,11 +0,0 @@
-# shellcheck shell=bash
-
-fixupOutputHooks+=(_gtk3CleanComments)
-
-# Clean comments that link to generator of the file
-_gtk3CleanComments() {
-    local f="${prefix:?}/lib/gtk-3.0/3.0.0/immodules.cache"
-    if [ -f "$f" ]; then
-        sed 's|Created by .*bin/gtk-query-|Created by bin/gtk-query-|' -i "$f"
-    fi
-}
diff --git a/pkgs/development/libraries/gtk/hooks/drop-icon-theme-cache.sh b/pkgs/development/libraries/gtk/hooks/drop-icon-theme-cache.sh
new file mode 100644
index 000000000000..8f2cb8a334ae
--- /dev/null
+++ b/pkgs/development/libraries/gtk/hooks/drop-icon-theme-cache.sh
@@ -0,0 +1,19 @@
+# shellcheck shell=bash
+
+# Packages often run gtk-update-icon-cache to include their icons in themes’ icon cache.
+# However, since each package is installed to its own prefix, the files will only collide.
+dropIconThemeCache() {
+    if [[ -z "${dontDropIconThemeCache:-}" ]]; then
+        local icondir="${out:?}/share/icons"
+        if [[ -d "${icondir}" ]]; then
+            # App icons are supposed to go to hicolor theme, since it is a fallback theme as per [icon-theme-spec], but some might still choose to install stylized icons to other themes.
+            find "${icondir}" -name 'icon-theme.cache' -print0 \
+              | while IFS= read -r -d '' file; do
+                echo "Removing ${file}"
+                rm -f "${file}"
+            done
+        fi
+    fi
+}
+
+preFixupPhases="$preFixupPhases dropIconThemeCache"
diff --git a/pkgs/development/libraries/gtk/hooks/gtk2-clean-immodules-cache.sh b/pkgs/development/libraries/gtk/hooks/gtk2-clean-immodules-cache.sh
new file mode 100644
index 000000000000..dde991fd27cd
--- /dev/null
+++ b/pkgs/development/libraries/gtk/hooks/gtk2-clean-immodules-cache.sh
@@ -0,0 +1,12 @@
+# shellcheck shell=bash
+
+fixupOutputHooks+=(_gtk2CleanComments)
+
+# Clean comments that link to generator of the file
+_gtk2CleanComments() {
+    local f="${prefix:?}/lib/gtk-2.0/2.10.0/immodules.cache"
+    if [ -f "$f" ]; then
+        sed 's|Created by .*bin/gtk-query-|Created by bin/gtk-query-|' -i "$f"
+    fi
+}
+
diff --git a/pkgs/development/libraries/gtk/hooks/gtk3-clean-immodules-cache.sh b/pkgs/development/libraries/gtk/hooks/gtk3-clean-immodules-cache.sh
new file mode 100644
index 000000000000..d2d5287831a0
--- /dev/null
+++ b/pkgs/development/libraries/gtk/hooks/gtk3-clean-immodules-cache.sh
@@ -0,0 +1,11 @@
+# shellcheck shell=bash
+
+fixupOutputHooks+=(_gtk3CleanComments)
+
+# Clean comments that link to generator of the file
+_gtk3CleanComments() {
+    local f="${prefix:?}/lib/gtk-3.0/3.0.0/immodules.cache"
+    if [ -f "$f" ]; then
+        sed 's|Created by .*bin/gtk-query-|Created by bin/gtk-query-|' -i "$f"
+    fi
+}
diff --git a/pkgs/development/libraries/gtk/patches/01-build-Fix-path-handling-in-pkgconfig.patch b/pkgs/development/libraries/gtk/patches/01-build-Fix-path-handling-in-pkgconfig.patch
new file mode 100644
index 000000000000..ec69a12514fe
--- /dev/null
+++ b/pkgs/development/libraries/gtk/patches/01-build-Fix-path-handling-in-pkgconfig.patch
@@ -0,0 +1,30 @@
+From 7b692e618c4183a51af3d3b0037f106c4fec2355 Mon Sep 17 00:00:00 2001
+From: worldofpeace <worldofpeace@protonmail.ch>
+Date: Fri, 19 Jul 2019 13:32:57 -0400
+Subject: [PATCH] build: Fix path handling in pkgconfig
+
+---
+ meson.build | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/meson.build b/meson.build
+index 36913b3f04..161b378ba5 100644
+--- a/meson.build
++++ b/meson.build
+@@ -834,10 +834,10 @@ configure_file(input: 'config.h.meson',
+ # pkg-config files - bit of a mess all of this
+ pkgconf = configuration_data()
+ 
+-pkgconf.set('prefix', get_option('prefix'))
++pkgconf.set('prefix', gtk_prefix)
+ pkgconf.set('exec_prefix', '${prefix}')
+-pkgconf.set('libdir', '${prefix}/@0@'.format(get_option('libdir')))
+-pkgconf.set('includedir', '${prefix}/@0@'.format(get_option('includedir')))
++pkgconf.set('libdir', gtk_libdir)
++pkgconf.set('includedir', join_paths('${prefix}', gtk_includedir))
+ pkgconf.set('GTK_API_VERSION', gtk_api_version)
+ pkgconf.set('VERSION', meson.project_version())
+ pkgconf.set('GTK_BINARY_VERSION', gtk_binary_version)
+-- 
+2.22.0
+
diff --git a/pkgs/development/libraries/gtk/patches/2.0-darwin-x11.patch b/pkgs/development/libraries/gtk/patches/2.0-darwin-x11.patch
new file mode 100644
index 000000000000..9725cfb84260
--- /dev/null
+++ b/pkgs/development/libraries/gtk/patches/2.0-darwin-x11.patch
@@ -0,0 +1,22 @@
+--- a/gdk/x11/gdkapplaunchcontext-x11.c
++++ b/gdk/x11/gdkapplaunchcontext-x11.c
+@@ -26,7 +26,6 @@
+ #include <unistd.h>
+ 
+ #include <glib.h>
+-#include <gio/gdesktopappinfo.h>
+ 
+ #include "gdkx.h"
+ #include "gdkapplaunchcontext.h"
+@@ -363,10 +362,7 @@
+   else
+     workspace_str = NULL;
+ 
+-  if (G_IS_DESKTOP_APP_INFO (info))
+-    application_id = g_desktop_app_info_get_filename (G_DESKTOP_APP_INFO (info));
+-  else
+-    application_id = NULL;
++  application_id = NULL;
+ 
+   startup_id = g_strdup_printf ("%s-%lu-%s-%s-%d_TIME%lu",
+                                 g_get_prgname (),
diff --git a/pkgs/development/libraries/gtk/patches/2.0-immodules.cache.patch b/pkgs/development/libraries/gtk/patches/2.0-immodules.cache.patch
new file mode 100644
index 000000000000..1b8231756e71
--- /dev/null
+++ b/pkgs/development/libraries/gtk/patches/2.0-immodules.cache.patch
@@ -0,0 +1,27 @@
+--- a/gtk/gtkrc.c	2014-09-30 05:02:17.000000000 +0900
++++ b/gtk/gtkrc.c	2016-04-09 17:39:51.363288355 +0900
+@@ -445,5 +445,23 @@
+   if (var)
+     result = g_strdup (var);
+ 
++  // check NIX_PROFILES paths.
++  const gchar *nixProfilesEnv = g_getenv ("NIX_PROFILES");
++  gchar *cachePath;
++  guint i;
++
++  if(nixProfilesEnv && !result){
++    gchar **paths = g_strsplit(nixProfilesEnv, " ", -1);
++    for (i = 0; paths[i] != NULL; i++){
++      cachePath = g_build_filename(paths[i], "etc", "gtk-2.0", "immodules.cache", NULL);
++      if( g_file_test( cachePath, G_FILE_TEST_EXISTS) ){
++        if(result) g_free(result);
++        result = g_strdup(cachePath);
++      }
++      g_free(cachePath);
++    }
++    g_strfreev(paths);
++  }
++
+   if (!result)
+     {
+
diff --git a/pkgs/development/libraries/gtk/patches/3.0-darwin-x11.patch b/pkgs/development/libraries/gtk/patches/3.0-darwin-x11.patch
new file mode 100644
index 000000000000..86631634b5bd
--- /dev/null
+++ b/pkgs/development/libraries/gtk/patches/3.0-darwin-x11.patch
@@ -0,0 +1,28 @@
+--- a/gdk/x11/gdkapplaunchcontext-x11.c
++++ b/gdk/x11/gdkapplaunchcontext-x11.c
+@@ -27,7 +27,9 @@
+ #include "gdkprivate-x11.h"
+ 
+ #include <glib.h>
++#if defined(HAVE_GIO_UNIX) && !defined(__APPLE__)
+ #include <gio/gdesktopappinfo.h>
++#endif
+ 
+ #include <string.h>
+ #include <unistd.h>
+@@ -352,10 +354,15 @@
+   else
+     workspace_str = NULL;
+ 
++#if defined(HAVE_GIO_UNIX) && !defined(__APPLE__)
+   if (G_IS_DESKTOP_APP_INFO (info))
+     application_id = g_desktop_app_info_get_filename (G_DESKTOP_APP_INFO (info));
+   else
+     application_id = NULL;
++#else
++  application_id = NULL;
++#warning Please add support for creating AppInfo from id for your OS
++#endif
+ 
+   startup_id = g_strdup_printf ("%s-%lu-%s-%s-%d_TIME%lu",
+                                 g_get_prgname (),
diff --git a/pkgs/development/libraries/gtk/patches/3.0-immodules.cache.patch b/pkgs/development/libraries/gtk/patches/3.0-immodules.cache.patch
new file mode 100644
index 000000000000..bbe5f28dbd3e
--- /dev/null
+++ b/pkgs/development/libraries/gtk/patches/3.0-immodules.cache.patch
@@ -0,0 +1,27 @@
+--- a/gtk/deprecated/gtkrc.c	2016-04-02 18:43:08.401663112 +0900
++++ b/gtk/deprecated/gtkrc.c	2016-04-02 18:29:19.927608592 +0900
+@@ -774,5 +774,23 @@
+   if (var)
+     result = g_strdup (var);
+ 
++  // check NIX_PROFILES paths.
++  const gchar *nixProfilesEnv = g_getenv ("NIX_PROFILES");
++  gchar *cachePath;
++  guint i;
++
++  if(nixProfilesEnv && !result){
++    gchar **paths = g_strsplit(nixProfilesEnv, " ", -1);
++    for (i = 0; paths[i] != NULL; i++){
++      cachePath = g_build_filename(paths[i], "etc", "gtk-3.0", "immodules.cache", NULL);
++      if( g_file_test( cachePath, G_FILE_TEST_EXISTS) ){
++        if(result) g_free(result);
++        result = g_strdup(cachePath);
++      }
++      g_free(cachePath);
++    }
++    g_strfreev(paths);
++  }
++
+   if (!result)
+     {
+ 
diff --git a/pkgs/development/libraries/gtk/patches/gtk2-theme-paths.patch b/pkgs/development/libraries/gtk/patches/gtk2-theme-paths.patch
new file mode 100644
index 000000000000..edd69b078076
--- /dev/null
+++ b/pkgs/development/libraries/gtk/patches/gtk2-theme-paths.patch
@@ -0,0 +1,40 @@
+Subject: [PATCHv2] gtk: Patch GTK+ to look for themes in profiles.
+To: guix-devel@gnu.org
+Date: Sun, 13 Mar 2016 15:17:37 +1100
+Url: https://lists.gnu.org/archive/html/guix-devel/2016-03/msg00492.html
+
+diff -Naur gtk+-2.24.28.new/gtk/gtkrc.c gtk+-2.24.28/gtk/gtkrc.c
+--- gtk+-2.24.28.new/gtk/gtkrc.c	2016-03-13 10:31:14.413644362 +1100
++++ gtk+-2.24.28/gtk/gtkrc.c	2016-03-13 12:51:34.723398423 +1100
+@@ -808,6 +808,8 @@
+   gchar *path = NULL;
+   const gchar *home_dir;
+   gchar *subpath;
++  const gchar * const *xdg_data_dirs;
++  gint i;
+ 
+   if (type)
+     subpath = g_strconcat ("gtk-2.0-", type,
+@@ -830,6 +832,22 @@
+     }
+ 
+   if (!path)
++    {
++      xdg_data_dirs = g_get_system_data_dirs ();
++      for (i = 0; xdg_data_dirs[i]; i++)
++        {
++          path = g_build_filename (xdg_data_dirs[i], "themes", name, subpath, NULL);
++          if (g_file_test (path, G_FILE_TEST_EXISTS))
++            break;
++          else
++            {
++              g_free (path);
++              path = NULL;
++            }
++        }
++    }
++
++  if (!path)
+     {
+       gchar *theme_dir = gtk_rc_get_theme_dir ();
+       path = g_build_filename (theme_dir, name, subpath, NULL);
