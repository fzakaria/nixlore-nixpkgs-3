From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gtk3: patch environment variables
Date: Sun, 03 Apr 2016 03:27:35 +0000
Message-ID: <14417.patch.4452fc9155f8@nixpkgs.nixlore.dev>
In-Reply-To: <14417@nixpkgs.nixlore.dev>
References: <14417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14417/commits/4452fc9155f8bc4081f2d82e35efcf7a6848684c
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch the following environment variables logic, enabling to use a
`GTK3_` version as an override:

- GTK_IM_MODULE_FILE
- GTK_THEME
- GTK_DATA_PREFIX
- GTK_PATH
- GTK_IM_MODULE
- GTK_EXE_PREFIX

Details at https://github.com/NixOS/nixpkgs/pull/14417
---
 pkgs/development/libraries/gtk+/3.x.nix       |   9 +-
 pkgs/development/libraries/gtk+/env-var.patch | 150 ++++++++++++++++++
 2 files changed, 152 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/libraries/gtk+/env-var.patch

diff --git a/pkgs/development/libraries/gtk+/3.x.nix b/pkgs/development/libraries/gtk+/3.x.nix
index f738f76ca029..0945c130c0b4 100644
--- a/pkgs/development/libraries/gtk+/3.x.nix
+++ b/pkgs/development/libraries/gtk+/3.x.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig gettext gobjectIntrospection perl ];
 
+  patches = [ ./env-var.patch ];
+
   buildInputs = [ libxkbcommon epoxy ];
   propagatedBuildInputs = with xlibs; with stdenv.lib;
     [ expat glib cairo pango gdk_pixbuf atk at_spi2_atk libXrandr libXrender libXcomposite libXi libXcursor ]
@@ -51,13 +53,6 @@ stdenv.mkDerivation rec {
 
   postInstall = "rm -rf $out/share/gtk-doc";
 
-  passthru = {
-    gtkExeEnvPostBuild = ''
-      rm $out/lib/gtk-3.0/3.0.0/immodules.cache
-      $out/bin/gtk-query-immodules-3.0 $out/lib/gtk-3.0/3.0.0/immodules/*.so > $out/lib/gtk-3.0/3.0.0/immodules.cache
-    ''; # workaround for bug of nix-mode for Emacs */ '';
-  };
-
   meta = {
     description = "A multi-platform toolkit for creating graphical user interfaces";
 
diff --git a/pkgs/development/libraries/gtk+/env-var.patch b/pkgs/development/libraries/gtk+/env-var.patch
new file mode 100644
index 000000000000..c0a32a8c4f39
--- /dev/null
+++ b/pkgs/development/libraries/gtk+/env-var.patch
@@ -0,0 +1,150 @@
+--- a/gtk/deprecated/gtkrc.c	2016-04-02 18:43:08.401663112 +0900
++++ b/gtk/deprecated/gtkrc.c	2016-04-02 18:29:19.927608592 +0900
+@@ -768,10 +768,13 @@
+ gchar *
+ gtk_rc_get_im_module_file (void)
+ {
++  const gchar *var3 = g_getenv ("GTK3_IM_MODULE_FILE");
+   const gchar *var = g_getenv ("GTK_IM_MODULE_FILE");
+   gchar *result = NULL;
+ 
+-  if (var)
++  if (var3)
++    result = g_strdup (var3);
++  else
+     result = g_strdup (var);
+ 
+   if (!result)
+
+--- a/gtk/gtksettings.c 2015-11-17 03:30:14.000000000 +0900
++++ b/gtk/gtksettings.c 2016-04-03 21:12:03.147713964 +0900
+@@ -3160,7 +3160,9 @@
+   *theme_name = NULL;
+   *theme_variant = NULL;
+ 
+-  if (g_getenv ("GTK_THEME"))
++  if (g_getenv ("GTK3_THEME"))
++    *theme_name = g_strdup (g_getenv ("GTK3_THEME"));
++  else if (g_getenv ("GTK_THEME"))
+     *theme_name = g_strdup (g_getenv ("GTK_THEME"));
+ 
+   if (*theme_name && **theme_name)
+
+--- a/gtk/inspector/visual.c    2015-11-17 03:30:14.000000000 +0900
++++ b/gtk/inspector/visual.c    2016-04-03 21:14:51.551667101 +0900
+@@ -256,7 +256,7 @@
+                           vis->priv->theme_combo, "active-id",
+                           G_BINDING_BIDIRECTIONAL | G_BINDING_SYNC_CREATE);
+ 
+-  if (g_getenv ("GTK_THEME") != NULL)
++  if ((g_getenv ("GTK_THEME") != NULL) || (g_getenv ("GTK3_THEME") != NULL))
+     {
+       /* theme is hardcoded, nothing we can do */
+       gtk_widget_set_sensitive (vis->priv->theme_combo, FALSE);
+@@ -271,7 +271,7 @@
+                           vis->priv->dark_switch, "active",
+                           G_BINDING_BIDIRECTIONAL | G_BINDING_SYNC_CREATE);
+ 
+-  if (g_getenv ("GTK_THEME") != NULL)
++  if ((g_getenv ("GTK_THEME") != NULL) || (g_getenv ("GTK3_THEME") != NULL))
+     {
+       /* theme is hardcoded, nothing we can do */
+       gtk_widget_set_sensitive (vis->priv->dark_switch, FALSE);
+
+--- a/gtk/gtkcssprovider.c      2015-11-17 04:02:32.000000000 +0900
++++ b/gtk/gtkcssprovider.c      2016-04-03 21:45:34.178574914 +0900
+@@ -2972,8 +2972,11 @@
+   const gchar *var;
+   gchar *path;
+ 
++  const gchar *var3 = g_getenv ("GTK3_DATA_PREFIX");
+   var = g_getenv ("GTK_DATA_PREFIX");
+-  if (var)
++  if (var3)
++    path = g_build_filename (var3, "share", "themes", NULL);
++  else if (var)
+     path = g_build_filename (var, "share", "themes", NULL);
+   else
+     path = g_build_filename (_gtk_get_data_prefix (), "share", "themes", NULL);
+@@ -3062,8 +3065,11 @@
+     return path;
+ 
+   /* Finally, try in the default theme directory */
++  const gchar *var3 = g_getenv ("GTK3_DATA_PREFIX");
+   var = g_getenv ("GTK_DATA_PREFIX");
+-  if (!var)
++  if (var3)
++    var = var3;
++  else if (!var)
+     var = _gtk_get_data_prefix ();
+ 
+   path = _gtk_css_find_theme_dir (var, "share" G_DIR_SEPARATOR_S "themes", name, variant);
+
+--- a/gtk/deprecated/gtkrc.c    2016-04-02 18:43:08.401663112 +0900
++++ b/gtk/deprecated/gtkrc.c    2016-04-03 21:47:56.737589013 +0900
+@@ -802,9 +802,12 @@
+   const gchar *var;
+   gchar *path;
+ 
++  const gchar *var3 = g_getenv ("GTK3_DATA_PREFIX");
+   var = g_getenv ("GTK_DATA_PREFIX");
+ 
+-  if (var)
++  if (var3)
++    path = g_build_filename (var3, "share", "themes", NULL);
++  else if (var)
+     path = g_build_filename (var, "share", "themes", NULL);
+   else
+     path = g_build_filename (_gtk_get_data_prefix (), "share", "themes", NULL);
+
+--- a/gtk/gtkmodules.c  2015-11-17 03:30:14.000000000 +0900
++++ b/gtk/gtkmodules.c  2016-04-03 22:04:18.475585197 +0900
+@@ -60,15 +60,22 @@
+   if (result)
+     return result;
+ 
++  const gchar *module_path_env3 = g_getenv ("GTK3_PATH");
+   module_path_env = g_getenv ("GTK_PATH");
++  const gchar *exe_prefix3 = g_getenv ("GTK3_EXE_PREFIX");
+   exe_prefix = g_getenv ("GTK_EXE_PREFIX");
+ 
+-  if (exe_prefix)
++  if (exe_prefix3)
++    default_dir = g_build_filename (exe_prefix3, "lib", "gtk-3.0", NULL);
++  else if (exe_prefix)
+     default_dir = g_build_filename (exe_prefix, "lib", "gtk-3.0", NULL);
+   else
+     default_dir = g_build_filename (_gtk_get_libdir (), "gtk-3.0", NULL);
+ 
+-  if (module_path_env)
++  if (module_path_env3)
++    module_path = g_build_path (G_SEARCHPATH_SEPARATOR_S,
++                               module_path_env3, default_dir, NULL);
++  else if (module_path_env)
+     module_path = g_build_path (G_SEARCHPATH_SEPARATOR_S,
+                                module_path_env, default_dir, NULL);
+   else
+
+--- a/gtk/gtkimmodule.c 2015-11-17 03:30:14.000000000 +0900
++++ b/gtk/gtkimmodule.c 2016-04-03 22:17:44.129673779 +0900
+@@ -809,8 +809,18 @@
+   if (!contexts_hash)
+     gtk_im_module_initialize ();
+ 
++  const gchar *envvar3 = g_getenv ("GTK3_IM_MODULE");
+   envvar = g_getenv ("GTK_IM_MODULE");
+-  if (envvar)
++  if (envvar3)
++    {
++        immodules = g_strsplit (envvar3, ":", 0);
++        context_id = lookup_immodule (immodules);
++        g_strfreev (immodules);
++
++        if (context_id)
++          return context_id;
++    }
++  else if (envvar)
+     {
+         immodules = g_strsplit (envvar, ":", 0);
+         context_id = lookup_immodule (immodules);
+
