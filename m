From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] gtk{2,3}: support architecture-dependent immodules
Date: Wed, 31 May 2017 20:23:50 +0000
Message-ID: <26287.patch.a0595c06a972@nixpkgs.nixlore.dev>
In-Reply-To: <26287@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287/commits/a0595c06a972b1615a846bcf1c312eba0a5b1776
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to have working input methods in 32-bit programs on a
64-bit system.
---
 .../libraries/gtk+/2.0-immodules.cache.patch  | 65 +++++++++++++------
 pkgs/development/libraries/gtk+/2.x.nix       | 10 ++-
 .../libraries/gtk+/3.0-immodules.cache.patch  | 65 +++++++++++++------
 pkgs/development/libraries/gtk+/3.x.nix       |  9 ++-
 4 files changed, 105 insertions(+), 44 deletions(-)

diff --git a/pkgs/development/libraries/gtk+/2.0-immodules.cache.patch b/pkgs/development/libraries/gtk+/2.0-immodules.cache.patch
index 1b8231756e71..520aaa8f2045 100644
--- a/pkgs/development/libraries/gtk+/2.0-immodules.cache.patch
+++ b/pkgs/development/libraries/gtk+/2.0-immodules.cache.patch
@@ -1,27 +1,52 @@
---- a/gtk/gtkrc.c	2014-09-30 05:02:17.000000000 +0900
-+++ b/gtk/gtkrc.c	2016-04-09 17:39:51.363288355 +0900
-@@ -445,5 +445,23 @@
+diff -ru3 gtk+-2.24.31-old/gtk/gtkrc.c gtk+-2.24.31/gtk/gtkrc.c
+--- gtk+-2.24.31-old/gtk/gtkrc.c	2017-05-31 17:16:50.621477657 +0300
++++ gtk+-2.24.31/gtk/gtkrc.c	2017-05-31 18:31:11.016403313 +0300
+@@ -440,11 +440,47 @@
+ gtk_rc_get_im_module_file (void)
+ {
+   const gchar *var = g_getenv ("GTK_IM_MODULE_FILE");
+-  gchar *result = NULL;
++  const gchar *nix_profiles = g_getenv ("NIX_PROFILES");
++  gchar *result = NULL, *candidate;
++  const gchar * const *nix_dirs;
++  gint i;
+ 
    if (var)
      result = g_strdup (var);
  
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
++  if(!result && nix_profiles)
++    {
++      nix_dirs = g_strsplit (nix_profiles, " ", -1);
++      for (i = 0; nix_dirs[i]; i++)
++        {
++          candidate = g_build_filename (nix_dirs[i], "etc", "gtk-2.0", "immodules-@system@.cache", NULL);
++          if (g_file_test (candidate, G_FILE_TEST_EXISTS))
++            {
++              if (result)
++                g_free (result);
++              result = candidate;
++            }
++          else
++            g_free (candidate);
++        }
++      if (!result)
++        {
++          for (i = 0; nix_dirs[i]; i++)
++            {
++              candidate = g_build_filename (nix_dirs[i], "etc", "gtk-2.0", "immodules.cache", NULL);
++              if (g_file_test (candidate, G_FILE_TEST_EXISTS))
++                {
++                  if (result)
++                    g_free (result);
++                  result = candidate;
++                }
++              else
++                g_free (candidate);
++            }
++        }
++      g_strfreev (nix_dirs);
 +    }
-+    g_strfreev(paths);
-+  }
 +
    if (!result)
      {
-
+       if (im_module_file)
diff --git a/pkgs/development/libraries/gtk+/2.x.nix b/pkgs/development/libraries/gtk+/2.x.nix
index f6e718d82e9a..4a9c323a39e3 100644
--- a/pkgs/development/libraries/gtk+/2.x.nix
+++ b/pkgs/development/libraries/gtk+/2.x.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, gettext, glib, atk, pango, cairo, perl, xorg
+{ stdenv, substituteAll, fetchurl, pkgconfig, gettext, glib, atk, pango, cairo, perl, xorg
 , gdk_pixbuf, libintlOrEmpty, xlibsWrapper
 , xineramaSupport ? stdenv.isLinux
 , cupsSupport ? true, cups ? null
@@ -30,7 +30,13 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ setupHook perl pkgconfig gettext ];
 
-  patches = [ ./2.0-immodules.cache.patch ./gtk2-theme-paths.patch ];
+  patches = [
+    (substituteAll {
+      src = ./2.0-immodules.cache.patch;
+      inherit (stdenv) system;
+    })
+    ./gtk2-theme-paths.patch
+  ];
 
   propagatedBuildInputs = with xorg;
     [ glib cairo pango gdk_pixbuf atk ]
diff --git a/pkgs/development/libraries/gtk+/3.0-immodules.cache.patch b/pkgs/development/libraries/gtk+/3.0-immodules.cache.patch
index bbe5f28dbd3e..8b0d8c3f6fcf 100644
--- a/pkgs/development/libraries/gtk+/3.0-immodules.cache.patch
+++ b/pkgs/development/libraries/gtk+/3.0-immodules.cache.patch
@@ -1,27 +1,52 @@
---- a/gtk/deprecated/gtkrc.c	2016-04-02 18:43:08.401663112 +0900
-+++ b/gtk/deprecated/gtkrc.c	2016-04-02 18:29:19.927608592 +0900
-@@ -774,5 +774,23 @@
+diff -ru3 gtk+-3.22.12-old/gtk/deprecated/gtkrc.c gtk+-3.22.12/gtk/deprecated/gtkrc.c
+--- gtk+-3.22.12-old/gtk/deprecated/gtkrc.c	2017-05-31 17:45:36.491760231 +0300
++++ gtk+-3.22.12/gtk/deprecated/gtkrc.c	2017-05-31 18:32:13.992465669 +0300
+@@ -769,11 +769,47 @@
+ gtk_rc_get_im_module_file (void)
+ {
+   const gchar *var = g_getenv ("GTK_IM_MODULE_FILE");
+-  gchar *result = NULL;
++  const gchar *nix_profiles = g_getenv ("NIX_PROFILES");
++  gchar *result = NULL, *candidate;
++  const gchar * const *nix_dirs;
++  gint i;
+ 
    if (var)
      result = g_strdup (var);
  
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
++  if(!result && nix_profiles)
++    {
++      nix_dirs = g_strsplit (nix_profiles, " ", -1);
++      for (i = 0; nix_dirs[i]; i++)
++        {
++          candidate = g_build_filename (nix_dirs[i], "etc", "gtk-3.0", "immodules-@system@.cache", NULL);
++          if (g_file_test (candidate, G_FILE_TEST_EXISTS))
++            {
++              if (result)
++                g_free (result);
++              result = candidate;
++            }
++          else
++            g_free (candidate);
++        }
++      if (!result)
++        {
++          for (i = 0; nix_dirs[i]; i++)
++            {
++              candidate = g_build_filename (nix_dirs[i], "etc", "gtk-3.0", "immodules.cache", NULL);
++              if (g_file_test (candidate, G_FILE_TEST_EXISTS))
++                {
++                  if (result)
++                    g_free (result);
++                  result = candidate;
++                }
++              else
++                g_free (candidate);
++            }
++        }
++      g_strfreev (nix_dirs);
 +    }
-+    g_strfreev(paths);
-+  }
 +
    if (!result)
      {
- 
+       if (im_module_file)
diff --git a/pkgs/development/libraries/gtk+/3.x.nix b/pkgs/development/libraries/gtk+/3.x.nix
index 917371678e9d..200b313973d4 100644
--- a/pkgs/development/libraries/gtk+/3.x.nix
+++ b/pkgs/development/libraries/gtk+/3.x.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, gettext, perl
+{ stdenv, substituteAll, fetchurl, pkgconfig, gettext, perl
 , expat, glib, cairo, pango, gdk_pixbuf, atk, at_spi2_atk, gobjectIntrospection
 , xorg, epoxy, json_glib, libxkbcommon, gmp
 , waylandSupport ? stdenv.isLinux, wayland, wayland-protocols
@@ -29,7 +29,12 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig gettext gobjectIntrospection perl ];
 
-  patches = [ ./3.0-immodules.cache.patch ];
+  patches = [
+    (substituteAll {
+      src = ./3.0-immodules.cache.patch;
+      inherit (stdenv) system;
+    })
+  ];
 
   buildInputs = [ libxkbcommon epoxy json_glib ];
   propagatedBuildInputs = with xorg; with stdenv.lib;
