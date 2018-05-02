From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm doesn't show a session chooser
Date: Wed, 02 May 2018 02:40:09 +0000
Message-ID: <34101.c385848430@nixpkgs.nixlore.dev>
In-Reply-To: <34101@nixpkgs.nixlore.dev>
References: <34101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34101#issuecomment-385848430
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I have fixed the issue in https://github.com/NixOS/nixpkgs/pull/39615:

![screenshot from 2018-05-02 04-39-03](https://user-images.githubusercontent.com/705123/39502850-dc32dd78-4dc2-11e8-872b-f242c463ac70.png)


In the future, we might want to use upstream session `desktop` files. The following GDM patch will be needed:

```patch
--- a/daemon/gdm-session.c
+++ b/daemon/gdm-session.c
@@ -343,6 +343,8 @@
 {
         GArray *search_array = NULL;
         char **search_dirs;
+        int i;
+        const gchar * const *system_data_dirs = g_get_system_data_dirs ();
 
         static const char *x_search_dirs[] = {
                 "/etc/X11/sessions/",
@@ -357,12 +359,27 @@
 
         g_array_append_vals (search_array, x_search_dirs, G_N_ELEMENTS (x_search_dirs));
 
+        for (i = 0; system_data_dirs[i]; i++) {
+                gchar *dir = g_build_filename (system_data_dirs[i], "xsessions", NULL);
+                g_array_insert_val (search_array, i, dir);
+        }
+
 #ifdef ENABLE_WAYLAND_SUPPORT
         if (!self->priv->ignore_wayland) {
 #ifdef ENABLE_USER_DISPLAY_SERVER
                 g_array_prepend_val (search_array, wayland_search_dir);
+
+                for (i = 0; system_data_dirs[i]; i++) {
+                        gchar *dir = g_build_filename (system_data_dirs[i], "wayland-sessions", NULL);
+                        g_array_insert_val (search_array, i, dir);
+                }
 #else
                 g_array_append_val (search_array, wayland_search_dir);
+
+                for (i = 0; system_data_dirs[i]; i++) {
+                        gchar *dir = g_build_filename (system_data_dirs[i], "wayland-sessions", NULL);
+                        g_array_append_val (search_array, dir);
+                }
 #endif
         }
 #endif
--- a/libgdm/gdm-sessions.c
+++ b/libgdm/gdm-sessions.c
@@ -162,7 +162,7 @@
 }
 
 static void
-collect_sessions_from_directory (const char *dirname)
+collect_sessions_from_directory (const char *dirname, void *user_data)
 {
         GDir       *dir;
         const char *filename;
@@ -216,19 +216,30 @@
 collect_sessions (void)
 {
         int         i;
-        const char *xorg_search_dirs[] = {
-                "/etc/X11/sessions/",
-                DMCONFDIR "/Sessions/",
-                DATADIR "/gdm/BuiltInSessions/",
-                DATADIR "/xsessions/",
-                NULL
-        };
+        GPtrArray *xorg_search_dirs = g_ptr_array_new ();
+        const gchar * const *system_data_dirs = g_get_system_data_dirs ();
+
+        g_ptr_array_add (xorg_search_dirs, g_strdup ("/etc/X11/sessions/"));
+        g_ptr_array_add (xorg_search_dirs, g_strdup (DMCONFDIR "/Sessions/"));
+        g_ptr_array_add (xorg_search_dirs, g_strdup (DATADIR "/gdm/BuiltInSessions/"));
+        g_ptr_array_add (xorg_search_dirs, g_strdup (DATADIR "/xsessions/"));
+
+        for (i = 0; system_data_dirs[i]; i++) {
+                g_ptr_array_add (xorg_search_dirs, g_build_filename (system_data_dirs[i], "xsessions", NULL));
+        }
+
+        g_ptr_array_add (xorg_search_dirs, NULL);
 
 #ifdef ENABLE_WAYLAND_SUPPORT
-        const char *wayland_search_dirs[] = {
-                DATADIR "/wayland-sessions/",
-                NULL
-        };
+        GPtrArray *wayland_search_dirs = g_ptr_array_new ();
+
+        g_ptr_array_add (wayland_search_dirs, g_strdup (DATADIR "/wayland-sessions/"));
+
+        for (i = 0; system_data_dirs[i]; i++) {
+                g_ptr_array_add (wayland_search_dirs, g_build_filename (system_data_dirs[i], "wayland-sessions", NULL));
+        }
+
+        g_ptr_array_add (wayland_search_dirs, NULL);
 #endif
 
         if (gdm_available_sessions_map == NULL) {
@@ -236,9 +247,9 @@
                                                                     g_free, (GDestroyNotify)gdm_session_file_free);
         }
 
-        for (i = 0; xorg_search_dirs [i] != NULL; i++) {
-                collect_sessions_from_directory (xorg_search_dirs [i]);
-        }
+        g_ptr_array_foreach (xorg_search_dirs, (GFunc) collect_sessions_from_directory, NULL);
+
+        g_ptr_array_free (xorg_search_dirs, TRUE);
 
 #ifdef ENABLE_WAYLAND_SUPPORT
 #ifdef ENABLE_USER_DISPLAY_SERVER
@@ -247,9 +258,9 @@
         }
 #endif
 
-        for (i = 0; wayland_search_dirs [i] != NULL; i++) {
-                collect_sessions_from_directory (wayland_search_dirs [i]);
-        }
+        g_ptr_array_foreach (wayland_search_dirs, (GFunc) collect_sessions_from_directory, NULL);
+
+        g_ptr_array_free (wayland_search_dirs, TRUE);
 #endif
 }
 
```
