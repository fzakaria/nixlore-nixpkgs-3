From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] phosh: fix JPEG XL wallpapers, expose plugin icon path, fix variable
Date: Mon, 14 Dec 2026 21:29:03 +0000
Message-ID: <602501.patch.6ed659a1dcae@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/6ed659a1dcae41cd5748625640fbc912b49ef1ff
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the following issue:
```
phosh[1895]: '/run/current-system/sw/share/backgrounds/gnome/blendpills-d.jxl' not found in cache
phosh[1895]: Failed to load background image: Unrecognized image file format
```

Copied from the gnome-shell package.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ph/phosh/package.nix             | 29 ++++++++++++++++++-
 .../ph/phosh/phosh-plugin-icon-dir.patch      | 12 ++++++++
 2 files changed, 40 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ph/phosh/phosh-plugin-icon-dir.patch

diff --git a/pkgs/by-name/ph/phosh/package.nix b/pkgs/by-name/ph/phosh/package.nix
index 4c1c8d8caac5..016b1c0ba141 100644
--- a/pkgs/by-name/ph/phosh/package.nix
+++ b/pkgs/by-name/ph/phosh/package.nix
@@ -12,6 +12,7 @@
   gi-docgen,
   glib,
   gmobile,
+  gnome,
   gnome-bluetooth,
   gnome-control-center,
   gnome-desktop,
@@ -23,6 +24,8 @@
   libadwaita,
   libgudev,
   libhandy,
+  libjxl,
+  librsvg,
   libsecret,
   libxkbcommon,
   meson,
@@ -44,6 +47,7 @@
   upower,
   wayland,
   wayland-scanner,
+  webp-pixbuf-loader,
   wrapGAppsHook4,
   xvfb-run,
 }:
@@ -81,6 +85,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-C2vnZYaR7i3z+IRRuYD8XK9D0i2oEQF9P/gU+pJJ4/c=";
   };
 
+  patches = [
+    ./phosh-plugin-icon-dir.patch
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   nativeBuildInputs = [
     docutils
     gi-docgen
@@ -158,11 +171,25 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
+  postInstall = ''
+    # Pull in WebP and JXL support for gnome-backgrounds.
+    # In postInstall to run before gappsWrapperArgsHook.
+    export GDK_PIXBUF_MODULE_FILE="${
+      gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
+        extraLoaders = [
+          libjxl
+          librsvg
+          webp-pixbuf-loader
+        ];
+      }
+    }"
+  '';
+
   # Depends on GSettings schemas in gnome-shell
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix XDG_DATA_DIRS : "${glib.getSchemaDataDirPath gnome-shell}"
-      --set GNOME_SESSION "${gnome-session}/bin/gnome-session"
+      --set PHOSH_GNOME_SESSION "${gnome-session}/bin/gnome-session"
     )
   '';
 
diff --git a/pkgs/by-name/ph/phosh/phosh-plugin-icon-dir.patch b/pkgs/by-name/ph/phosh/phosh-plugin-icon-dir.patch
new file mode 100644
index 000000000000..2e3534fe4ed8
--- /dev/null
+++ b/pkgs/by-name/ph/phosh/phosh-plugin-icon-dir.patch
@@ -0,0 +1,12 @@
+diff --git a/plugins/meson.build b/plugins/meson.build
+index afec5e99..f2800660 100644
+--- a/plugins/meson.build
++++ b/plugins/meson.build
+@@ -49,6 +49,7 @@ pkgconfig.generate(
+     'quick_setting_plugins_dir=@0@'.format(plugins_dir),
+     'quick_setting_prefs_dir=@0@'.format(plugin_prefs_dir),
+     'status_icons_plugins_dir=@0@'.format(plugins_dir),
++    'phosh_plugin_icon_dir=@0@'.format(phosh_plugin_icon_dir),
+   ],
+   subdirs: phosh_plugin_header_subdir,
+   version: meson.project_version(),
