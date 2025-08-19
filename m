From: "dmitmel" <dmitmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Whisker Menu doesn't update after rebuild
Date: Tue, 19 Aug 2025 00:31:21 +0000
Message-ID: <23345.c3198814932@nixpkgs.nixlore.dev>
In-Reply-To: <23345@nixpkgs.nixlore.dev>
References: <23345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23345#issuecomment-3198814932
X-GitHub-Login: dmitmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I more or less figured this out and came up with a hack that sort of works. Xfce-whiskermenu, and some other components of Xfce (such as the menu that pops up on Alt+F1, or the Application Finder panel plugin), use a library called Garcon (which was also developed by the Xfce team) for loading application menus `/etc/xdg/menus/*` and parsing the metadata of all applications from their `*.desktop` files. Normally, Garcon watches for updates in `$XDG_DATA_DIRS/share/applications/`, but its watching mechanism is oblivious to how Nix handles installation of applications, i.e. by substituting the links to `/run/current-system` and profiles in `/etc/profiles/per-user` or `~/.local/state/nix/profiles`, instead of putting the new `*.desktop` files into `/usr/share/applications`, `~/.local/share/applications` and the like.

To address this, I borrowed an idea from <https://github.com/NixOS/nixpkgs/blob/32f313e49e42f715491e1ea7b306a87c16fe0388/pkgs/by-name/gl/glib/glib-appinfo-watch.patch>, basically, we need to also watch the directories containing built NixOS profiles in addition to the stuff that Garcon already watches, which makes it *sort of* work, but not quite, since the icons are not being updated. In any case, here's a patch, I'll hopefully get this into nixpkgs, although that would be my first contribution.
```diff
diff --git a/garcon/garcon-menu.c b/garcon/garcon-menu.c
index 3ad1ece..34967d8 100644
--- a/garcon/garcon-menu.c
+++ b/garcon/garcon-menu.c
@@ -1837,6 +1837,39 @@ garcon_menu_get_element_equal (GarconMenuElement *element,
 
 
 
+static void
+garcon_menu_nix_profile_changed (GarconMenu *menu,
+                                 GFile *file,
+                                 GFile *other_file,
+                                 GFileMonitorEvent event_type,
+                                 GFileMonitor *monitor);
+
+static void
+garcon_menu_monitor_nix_profiles (GarconMenu *menu)
+{
+  g_return_if_fail (GARCON_IS_MENU (menu));
+  g_return_if_fail (menu->priv->parent == NULL);
+
+  GList *dirs = NULL;
+
+  dirs = g_list_prepend (dirs, g_file_new_for_path ("/nix/var/nix/profiles"));
+  dirs = g_list_prepend (dirs, g_file_new_for_path ("/etc/profiles/per-user"));
+
+  const gchar *user = g_get_user_name ();
+  if (user != NULL)
+    dirs = g_list_prepend (dirs, g_file_new_build_filename ("/nix/var/nix/profiles/per-user", user, NULL));
+
+  const gchar *user_state = g_get_user_state_dir ();
+  if (user_state != NULL)
+    dirs = g_list_prepend (dirs, g_file_new_build_filename (user_state, "nix/profiles", NULL));
+
+  garcon_menu_monitor_files (menu, dirs, garcon_menu_nix_profile_changed);
+
+  _garcon_g_list_free_full (dirs, g_object_unref);
+}
+
+
+
 static void
 garcon_menu_start_monitoring (GarconMenu *menu)
 {
@@ -1847,6 +1880,8 @@ garcon_menu_start_monitoring (GarconMenu *menu)
   /* Let only the root menu monitor menu files, merge files/directories and app dirs */
   if (menu->priv->parent == NULL)
     {
+      garcon_menu_monitor_nix_profiles (menu);
+
       garcon_menu_monitor_menu_files (menu);
 
       garcon_menu_monitor_files (menu, menu->priv->merge_files,
@@ -2170,6 +2205,26 @@ garcon_menu_file_emit_reload_required (GarconMenu *menu)
 
 
 
+static void
+garcon_menu_nix_profile_changed (GarconMenu *menu,
+                                 GFile *file,
+                                 GFile *other_file,
+                                 GFileMonitorEvent event_type,
+                                 GFileMonitor *monitor)
+{
+  g_return_if_fail (GARCON_IS_MENU (menu));
+  g_return_if_fail (menu->priv->parent == NULL);
+
+  g_mutex_lock (&menu->priv->load_lock);
+
+  garcon_menu_debug (file, event_type, "nix profile changed");
+  garcon_menu_file_emit_reload_required (menu);
+
+  g_mutex_unlock (&menu->priv->load_lock);
+}
+
+
+
 static void
 garcon_menu_file_changed (GarconMenu *menu,
                           GFile *file,
```
