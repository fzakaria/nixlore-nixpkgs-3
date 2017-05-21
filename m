From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lightdm: allow cursor theme customisation.
Date: Sun, 21 May 2017 18:10:11 +0000
Message-ID: <25974.patch.48375af7c495@nixpkgs.nixlore.dev>
In-Reply-To: <25974@nixpkgs.nixlore.dev>
References: <25974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25974/commits/48375af7c495f28d744d136ec17d0662deec67ab
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/lightdm-greeters/gtk.nix | 35 +++++++++++++-
 .../lightdm-gtk-greeter/cursors.patch         | 46 +++++++++++++++++++
 .../lightdm-gtk-greeter/default.nix           |  2 +-
 3 files changed, 81 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/display-managers/lightdm-gtk-greeter/cursors.patch

diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
index 1d5dcb2c7cbe..402be9dff952 100644
--- a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
@@ -12,6 +12,7 @@ let
 
   theme = cfg.theme.package;
   icons = cfg.iconTheme.package;
+  cursors = cfg.cursorTheme.package;
 
   # The default greeter provided with this expression is the GTK greeter.
   # Again, we need a few things in the environment for the greeter to run with
@@ -28,7 +29,8 @@ let
         --set GTK_EXE_PREFIX "${theme}" \
         --set GTK_DATA_PREFIX "${theme}" \
         --set XDG_DATA_DIRS "${theme}/share:${icons}/share" \
-        --set XDG_CONFIG_HOME "${theme}/share"
+        --set XDG_CONFIG_HOME "${theme}/share" \
+        --set XCURSOR_PATH "${cursors}/share/icons"
 
       cat - > $out/lightdm-gtk-greeter.desktop << EOF
       [Desktop Entry]
@@ -44,6 +46,8 @@ let
     [greeter]
     theme-name = ${cfg.theme.name}
     icon-theme-name = ${cfg.iconTheme.name}
+    cursor-theme-name = ${cfg.cursorTheme.name}
+    cursor-theme-size = ${toString cfg.cursorTheme.size}
     background = ${ldmcfg.background}
     ${cfg.extraConfig}
     '';
@@ -104,6 +108,35 @@ in
 
       };
 
+      cursorTheme = {
+
+        package = mkOption {
+          type = types.package;
+          default = pkgs.gnome3.defaultIconTheme;
+          defaultText = "pkgs.gnome3.defaultCursorTheme";
+          description = ''
+            The package path that contains the cursor theme given in the name option.
+          '';
+        };
+
+        name = mkOption {
+          type = types.str;
+          default = "Adwaita";
+          description = ''
+            Name of the cursor theme to use for the lightdm-gtk-greeter.
+          '';
+        };
+
+        size = mkOption {
+          type = types.int;
+          default = 32;
+          description = ''
+            Size of the cursor theme to use for the lightdm-gtk-greeter.
+          '';
+        };
+
+      };
+
       extraConfig = mkOption {
         type = types.lines;
         default = "";
diff --git a/pkgs/applications/display-managers/lightdm-gtk-greeter/cursors.patch b/pkgs/applications/display-managers/lightdm-gtk-greeter/cursors.patch
new file mode 100644
index 000000000000..9e27d4298a20
--- /dev/null
+++ b/pkgs/applications/display-managers/lightdm-gtk-greeter/cursors.patch
@@ -0,0 +1,46 @@
+--- a/src/greeterconfiguration.h        2016-10-06 02:13:23.000000000 +0100
++++ b/src/greeterconfiguration.h        2017-03-22 19:20:44.913861615 +0000
+@@ -11,6 +11,8 @@
+ #define CONFIG_KEY_SCREENSAVER_TIMEOUT  "screensaver-timeout"
+ #define CONFIG_KEY_THEME                "theme-name"
+ #define CONFIG_KEY_ICON_THEME           "icon-theme-name"
++#define CONFIG_KEY_CURSOR_THEME         "cursor-theme-name"
++#define CONFIG_KEY_CURSOR_THEME_SIZE    "cursor-theme-size"
+ #define CONFIG_KEY_FONT                 "font-name"
+ #define CONFIG_KEY_DPI                  "xft-dpi"
+ #define CONFIG_KEY_ANTIALIAS            "xft-antialias"
+diff -Naur a/src/lightdm-gtk-greeter.c b/src/lightdm-gtk-greeter.c
+--- a/src/lightdm-gtk-greeter.c 2016-10-06 10:31:54.000000000 +0100
++++ b/src/lightdm-gtk-greeter.c 2017-03-23 20:39:40.476678709 +0000
+@@ -275,7 +275,8 @@
+ /* a11y indicator */
+ static gchar *default_font_name,
+              *default_theme_name,
+-             *default_icon_theme_name;
++             *default_icon_theme_name,
++             *default_cursor_theme_name;
+ void a11y_font_cb (GtkCheckMenuItem *item);
+ void a11y_contrast_cb (GtkCheckMenuItem *item);
+ void a11y_keyboard_cb (GtkCheckMenuItem *item, gpointer user_data);
+@@ -2745,6 +2746,21 @@
+     g_object_get (gtk_settings_get_default (), "gtk-icon-theme-name", &default_icon_theme_name, NULL);
+     g_debug ("[Configuration] Icons theme: '%s'", default_icon_theme_name);
+ 
++    value = config_get_string (NULL, CONFIG_KEY_CURSOR_THEME, NULL);
++    if (value)
++    {
++        g_debug ("[Configuration] Changing cursor theme to '%s'", value);
++        g_object_set (gtk_settings_get_default (), "gtk-cursor-theme-name", value, NULL);
++        g_free (value);
++    }
++    g_object_get (gtk_settings_get_default (), "gtk-cursor-theme-name", &default_cursor_theme_name, NULL);
++    g_debug ("[Configuration] Cursor theme: '%s'", default_cursor_theme_name);
++
++    if (config_has_key(NULL, CONFIG_KEY_CURSOR_THEME_SIZE))
++    {
++        g_object_set (gtk_settings_get_default (), "gtk-cursor-theme-size", config_get_int (NULL, CONFIG_KEY_CURSOR_THEME_SIZE, 16), NULL);
++    }
++
+     value = config_get_string (NULL, CONFIG_KEY_FONT, "Sans 10");
+     if (value)
+     {
diff --git a/pkgs/applications/display-managers/lightdm-gtk-greeter/default.nix b/pkgs/applications/display-managers/lightdm-gtk-greeter/default.nix
index 235d4d16a405..c0f5f74efef1 100644
--- a/pkgs/applications/display-managers/lightdm-gtk-greeter/default.nix
+++ b/pkgs/applications/display-managers/lightdm-gtk-greeter/default.nix
@@ -12,7 +12,6 @@ let
 in
 stdenv.mkDerivation rec {
   name = "lightdm-gtk-greeter-${version}";
-
   src = fetchurl {
     url = "${meta.homepage}/${ver_branch}/${version}/+download/${name}.tar.gz";
     sha256 = "031iv7zrpv27zsvahvfyrm75zdrh7591db56q89k8cjiiy600r1j";
@@ -24,6 +23,7 @@ stdenv.mkDerivation rec {
       url = "https://588764.bugs.gentoo.org/attachment.cgi?id=442616";
       sha256 = "0r383kjkvq9yanjc1lk878xc5g8993pjgxylqhhjb5rkpi1mbfsv";
     })
+    ./cursors.patch
   ];
 
   buildInputs = [ pkgconfig lightdm intltool makeWrapper ]
