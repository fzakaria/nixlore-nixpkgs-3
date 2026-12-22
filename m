From: "Victor Fuentes" <vlinkz@snowflakeos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: refresh app list on nix profile changes
Date: Tue, 22 Dec 2026 04:25:50 +0000
Message-ID: <605848.patch.e7f7de1cf548@nixpkgs.nixlore.dev>
In-Reply-To: <605848@nixpkgs.nixlore.dev>
References: <605848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605848/commits/e7f7de1cf548cf3e101b7c31d4c988bf717b6966
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glib caches the app list for each dir in XDG_DATA_DIRS. When multiple
dirs have the same app, the earlier one hides the later one. Profile dirs
are symlinks into the store, so glib ends up watching a store path that
never changes, and our patch only refreshed the extra entry it adds for
the profile. When an app moved to a lower precedence profile, the stale
cache for the old profile still listed it and hid the new copy.

Now when a Nix profile changes, refresh the entire app list instead of
just part of it. This prevents apps from disappearing from the list when
moved from one profile to another.
---
 pkgs/by-name/gl/glib/glib-appinfo-watch.patch | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glib/glib-appinfo-watch.patch b/pkgs/by-name/gl/glib/glib-appinfo-watch.patch
index c99b9e9e9768..991b9018770f 100644
--- a/pkgs/by-name/gl/glib/glib-appinfo-watch.patch
+++ b/pkgs/by-name/gl/glib/glib-appinfo-watch.patch
@@ -1,5 +1,5 @@
 diff --git a/gio/gdesktopappinfo.c b/gio/gdesktopappinfo.c
-index 87db7a97a..2e1689ed7 100644
+index 608de9c73..ca9286c2f 100644
 --- a/gio/gdesktopappinfo.c
 +++ b/gio/gdesktopappinfo.c
 @@ -147,6 +147,7 @@ typedef struct
@@ -47,7 +47,22 @@ index 87db7a97a..2e1689ed7 100644
      {
        gchar *alternative_dir;
  
-@@ -1650,6 +1660,47 @@ desktop_file_dirs_lock (void)
+@@ -261,7 +271,13 @@ desktop_file_dir_changed (GFileMonitor      *monitor,
+       g_free (alternative_dir);
+     }
+ 
+-  if (!do_nothing)
++  if (dir->nix_profile_watch_dir != NULL)
++    {
++      /* XDG_DATA_DIRS entries may point into the old profile, so reset them too. */
++      for (guint i = 0; i < desktop_file_dirs->len; i++)
++        desktop_file_dir_reset (g_ptr_array_index (desktop_file_dirs, i));
++    }
++  else if (!do_nothing)
+     desktop_file_dir_reset (dir);
+ 
+   g_mutex_unlock (&desktop_file_dir_lock);
+@@ -1667,6 +1683,47 @@ desktop_file_dirs_lock (void)
        for (i = 0; dirs[i]; i++)
          g_ptr_array_add (desktop_file_dirs, desktop_file_dir_new (dirs[i]));
  
