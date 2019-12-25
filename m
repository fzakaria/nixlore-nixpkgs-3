From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mate DE cannot list themes
Date: Wed, 25 Dec 2019 16:48:32 +0000
Message-ID: <75445.c568915338@nixpkgs.nixlore.dev>
In-Reply-To: <75445@nixpkgs.nixlore.dev>
References: <75445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75445#issuecomment-568915338
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following patch `mate-appearance-properties` find the themes.
``` patch
diff -ur mate-control-center-1.22.2.orig/capplets/appearance/appearance-main.c mate-control-center-1.22.2/capplets/appearance/appearance-main.c
--- mate-control-center-1.22.2.orig/capplets/appearance/appearance-main.c	2019-09-20 07:15:07.000000000 -0300
+++ mate-control-center-1.22.2/capplets/appearance/appearance-main.c	2019-12-24 19:28:13.258038139 -0300
@@ -18,6 +18,7 @@
  * 51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA.
  */
 
+#include <glib.h>
 #include <glib/gi18n.h>
 #include <libmate-desktop/mate-gsettings.h>
 #include "appearance.h"
@@ -140,6 +141,13 @@
 int
 main (int argc, char **argv)
 {
+
+  const char* const* system_data_dirs;
+  system_data_dirs = g_get_system_data_dirs();
+  g_debug("mate-appearance-properties\n");
+  for (int i = 0; system_data_dirs[i]; i++)
+     g_print("XDG_DATA_DIRS[%i]: %s\n", i, system_data_dirs[i]);
+
   AppearanceData *data;
   GtkWidget *w;
   GtkStyleContext *context;
diff -ur mate-control-center-1.22.2.orig/capplets/common/mate-theme-info.c mate-control-center-1.22.2/capplets/common/mate-theme-info.c
--- mate-control-center-1.22.2.orig/capplets/common/mate-theme-info.c	2019-09-20 07:15:07.000000000 -0300
+++ mate-control-center-1.22.2/capplets/common/mate-theme-info.c	2019-12-25 13:15:56.501037527 -0300
@@ -1786,13 +1786,16 @@
   /* Add all the toplevel theme dirs. */
   /* $datadir/themes */
   top_theme_dir_string = gtk_rc_get_theme_dir ();
-  top_theme_dir = g_file_new_for_path (top_theme_dir_string);
+  g_print("toplevel top_theme_dir_string = %s\n", top_theme_dir_string);
+  //top_theme_dir = g_file_new_for_path (top_theme_dir_string);
+  top_theme_dir = g_file_new_for_path ("/run/current-system/sw/share/themes");
   g_free (top_theme_dir_string);
   add_top_theme_dir_monitor (top_theme_dir, 1, NULL);
   g_object_unref (top_theme_dir);
 
   /* ~/.themes */
   top_theme_dir_string  = g_build_filename (g_get_home_dir (), ".themes", NULL);
+  g_print("user top_theme_dir_string = %s\n", top_theme_dir_string);
   top_theme_dir = g_file_new_for_path (top_theme_dir_string);
   g_free (top_theme_dir_string);
   if (!g_file_query_exists (top_theme_dir, NULL))
```
