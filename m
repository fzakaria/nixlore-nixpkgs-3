From: "Julio Gutierrez" <413330+bubuntux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunar-archive-plugin: discover .tap wrappers from archive manager prefix
Date: Sun, 27 Dec 2026 16:15:12 +0000
Message-ID: <608118.patch.fa92e01c0736@nixpkgs.nixlore.dev>
In-Reply-To: <608118@nixpkgs.nixlore.dev>
References: <608118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608118/commits/fa92e01c0736e3b816ef7d143555ed57d04c876d
X-GitHub-Login: bubuntux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tap_backend_mime_wrapper()` only checks its own compile-time
`LIBEXECDIR/thunar-archive-plugin/%s.tap`. Archive managers that ship
their own `.tap` wrapper (such as `xarchiver`) install it under their
own Nix store prefix, so Thunar fails with "No suitable archive manager
found".

When no wrapper exists in `LIBEXECDIR`, resolve `realpath()` on the
handler's `.desktop` file and look up
`<prefix>/libexec/thunar-archive-plugin/%s.tap`. This works regardless
of whether the archive manager is installed via `systemPackages`,
`home.packages`, `nix profile`, or `programs.thunar.plugins`.

Fixes #248192
---
 .../discover-tap-from-desktop.patch           | 74 +++++++++++++++++++
 .../th/thunar-archive-plugin/package.nix      |  4 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/th/thunar-archive-plugin/discover-tap-from-desktop.patch

diff --git a/pkgs/by-name/th/thunar-archive-plugin/discover-tap-from-desktop.patch b/pkgs/by-name/th/thunar-archive-plugin/discover-tap-from-desktop.patch
new file mode 100644
index 000000000000..48ef6def5f0d
--- /dev/null
+++ b/pkgs/by-name/th/thunar-archive-plugin/discover-tap-from-desktop.patch
@@ -0,0 +1,74 @@
+--- a/meson.build
++++ b/meson.build
+@@ -22,6 +22,7 @@ dependency_versions = {
+ }
+ 
+ glib = dependency('glib-2.0', version: dependency_versions['glib'])
++gio_unix = dependency('gio-unix-2.0', version: dependency_versions['glib'])
+ gtk = dependency('gtk+-3.0', version: dependency_versions['gtk'])
+ libxfce4util = dependency('libxfce4util-1.0', version: dependency_versions['xfce4'])
+ thunarx = dependency('thunarx-3', version: dependency_versions['xfce4'])
+--- a/thunar-archive-plugin/meson.build
++++ b/thunar-archive-plugin/meson.build
+@@ -15,6 +15,7 @@ shared_module(
+   ],
+   dependencies: [
+     glib,
++    gio_unix,
+     gtk,
+     libxfce4util,
+     thunarx,
+--- a/thunar-archive-plugin/tap-backend.c
++++ b/thunar-archive-plugin/tap-backend.c
+@@ -29,7 +29,9 @@
+ #ifdef HAVE_STRING_H
+ #include <string.h>
+ #endif
++#include <stdlib.h>
+ 
++#include <gio/gdesktopappinfo.h>
+ #include <libxfce4util/libxfce4util.h>
+ #include <thunar-archive-plugin/tap-backend.h>
+ #ifdef GDK_WINDOWING_WAYLAND
+@@ -368,9 +370,40 @@
+   /* check if the wrapper script exists */
+   if (!g_file_test (filename, G_FILE_TEST_IS_EXECUTABLE))
+     {
+-      /* no wrapper then */
+       g_free (filename);
+       filename = NULL;
++
++      /* On NixOS, archive managers that ship their own .tap wrapper (such as
++       * xarchiver) install it under their own store prefix rather than
++       * LIBEXECDIR. Resolve the .desktop file symlink to locate that prefix. */
++      if (G_IS_DESKTOP_APP_INFO (mime_application))
++        {
++          const gchar *desktop_file = g_desktop_app_info_get_filename (G_DESKTOP_APP_INFO (mime_application));
++          if (desktop_file != NULL)
++            {
++              char *resolved = realpath (desktop_file, NULL);
++              if (resolved != NULL)
++                {
++                  gchar *applications_dir = g_path_get_dirname (resolved);
++                  gchar *share_dir = g_path_get_dirname (applications_dir);
++                  gchar *prefix = g_path_get_dirname (share_dir);
++                  gchar *tap_name = g_strdup_printf ("%s.tap", base_name);
++
++                  filename = g_build_filename (prefix, "libexec", "thunar-archive-plugin", tap_name, NULL);
++                  if (!g_file_test (filename, G_FILE_TEST_IS_EXECUTABLE))
++                    {
++                      g_free (filename);
++                      filename = NULL;
++                    }
++
++                  g_free (tap_name);
++                  g_free (prefix);
++                  g_free (share_dir);
++                  g_free (applications_dir);
++                  free (resolved);
++                }
++            }
++        }
+     }
+ 
+   /* cleanup */
diff --git a/pkgs/by-name/th/thunar-archive-plugin/package.nix b/pkgs/by-name/th/thunar-archive-plugin/package.nix
index 0a544de1728c..360d6278de58 100644
--- a/pkgs/by-name/th/thunar-archive-plugin/package.nix
+++ b/pkgs/by-name/th/thunar-archive-plugin/package.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-/WLkEqzFAKpB7z8mWSgufo4Qbj6KP3Ax8MWVZxIwDs0=";
   };
 
+  patches = [
+    ./discover-tap-from-desktop.patch
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
