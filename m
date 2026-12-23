From: "Fabio Batista" <fabio@atelie.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpaste: 45.5 -> 51.3
Date: Wed, 23 Dec 2026 18:35:15 +0000
Message-ID: <606573.patch.a00f7382ae1e@nixpkgs.nixlore.dev>
In-Reply-To: <606573@nixpkgs.nixlore.dev>
References: <606573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606573/commits/a00f7382ae1ec7684511bdd8fb945a11ca90b201
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Keruspe/GPaste/blob/v51.3/NEWS

The 45.x series declares support only up to GNOME Shell 50, so its extension is refused on the 51.1 that nixpkgs now ships. 51.3 is the
series for GNOME 51 and names 51 in its metadata.

After bumping to v51.3, some more changes to the package surfaced:

- We can drop `fix-paths.patch`. Upstream reworked the settings lookup in 51.3  (create_g_settings is gone), and the extension finds the schema through the session's XDG_DATA_DIRS, which the NixOS module sets up.
- We can also drop `gjs` and `gtk3`: the 51.3 configure no longer looks for them.
- We had to add the optional feature dependencies (`libsodium`, `sqlite`, `libsecret`, `libpwquality`). The meson setup hook builds with `-Dauto_features=enabled`, so those features are not optional in nixpkgs and configure fails without their dependencies present.
- We also had to add `mutter` and the libraries its `pkg-config` file needs for cflags: the extension now also builds an opt-in in-shell daemon that links `libmutter-51`.
- We now have to pass `dbus-interfaces-dir`, which the configure otherwise asks dbus for.

Also updated the release notes with the user-level observed changes and new behavior.

Assisted-by: OpenCode agent (DeepSeek V4.1 Flash)
(cherry picked from commit 4d9ca750b81cc6cad6ee7202a771c9de67d59389)
---
 doc/release-notes/rl-2611.section.md   |  5 ++
 pkgs/by-name/gp/gpaste/fix-paths.patch | 16 -------
 pkgs/by-name/gp/gpaste/package.nix     | 64 ++++++++++++++++++--------
 3 files changed, 50 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/gp/gpaste/fix-paths.patch

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index e99fd01dbfa8..e596193fa064 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -119,6 +119,11 @@
 
 - `geeqie` has been updated to 3.3, which ports it from GTK3 to GTK4. All `--action` command-line parameters have changed and some default shortcuts now follow GNOME conventions. On first start, shortcuts and `geeqierc.xml` are converted one way, and the old file is kept as a backup. Standalone collection windows were removed in 3.2. See the [upstream NEWS](https://github.com/BestImageViewer/geeqie/blob/v3.3/NEWS).
 
+- `gpaste` has been updated from 45.5 to [51.3](https://github.com/Keruspe/GPaste/blob/v51.3/NEWS).
+  It is now a GTK 4 and libadwaita application, which drops the GTK 3 `libgpaste-gtk3` library, and its D-Bus interface moved to `org.gnome.GPaste3`, so third-party clients need updating.
+  The GNOME Shell extension requires GNOME Shell 51.
+  On first start, the daemon offers to migrate the existing history to one of the new storage backends (text or SQLite, optionally encrypted); declining the dialog keeps the current format.
+
 - []{#x86_64-darwin-26.11}
 
   Support for `x86_64-darwin` has been dropped, due to Apple’s deprecation of the platform and limited build infrastructure and developer time.
diff --git a/pkgs/by-name/gp/gpaste/fix-paths.patch b/pkgs/by-name/gp/gpaste/fix-paths.patch
deleted file mode 100644
index ebebc8a20bd6..000000000000
--- a/pkgs/by-name/gp/gpaste/fix-paths.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/src/libgpaste/gpaste/gpaste-settings.c b/src/libgpaste/gpaste/gpaste-settings.c
-index 830f5e0b..c8df0e11 100644
---- a/src/libgpaste/gpaste/gpaste-settings.c
-+++ b/src/libgpaste/gpaste/gpaste-settings.c
-@@ -1039,7 +1039,10 @@ create_g_settings (void)
-     }
-     else
-     {
--        return g_settings_new (G_PASTE_SETTINGS_NAME);
-+        // library used by introspection requires schemas but we cannot set XDG_DATA_DIRS for the library
-+        g_autoptr (GSettingsSchemaSource) schema_source = g_settings_schema_source_new_from_directory ("@gschemasCompiled@", NULL, FALSE, NULL);
-+        g_autoptr (GSettingsSchema) schema = g_settings_schema_source_lookup (schema_source, G_PASTE_SETTINGS_NAME, FALSE);
-+        return g_settings_new_full (schema, NULL, NULL);
-     }
- }
- 
diff --git a/pkgs/by-name/gp/gpaste/package.nix b/pkgs/by-name/gp/gpaste/package.nix
index 2060367540c0..0c8b89ebab50 100644
--- a/pkgs/by-name/gp/gpaste/package.nix
+++ b/pkgs/by-name/gp/gpaste/package.nix
@@ -2,18 +2,32 @@
   stdenv,
   lib,
   fetchurl,
-  gjs,
+  at-spi2-core,
+  gcr_4,
   glib,
   gobject-introspection,
-  gtk3,
+  graphene,
+  gsettings-desktop-schemas,
   gtk4,
-  gcr_4,
+  lcms2,
+  libGL,
   libadwaita,
+  libpwquality,
+  libsecret,
+  libsodium,
+  libx11,
+  libxfixes,
+  libxkbcommon,
+  libxi,
   meson,
+  mutter,
   ninja,
   pango,
+  pixman,
   pkg-config,
+  sqlite,
   vala,
+  wayland,
   desktop-file-utils,
   directoryListingUpdater,
   wrapGAppsHook3,
@@ -21,24 +35,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpaste";
-  version = "45.5";
+  version = "51.3";
 
   src = fetchurl {
     url = "https://www.imagination-land.org/files/gpaste/GPaste-${finalAttrs.version}.tar.xz";
-    hash = "sha256-seoPqmec9F4/zwmLjpAOUBBIVvLbFRMVPZ3jcloRrZE=";
+    hash = "sha256-rHtmsbojSPCfgwPhA+5VvSa9nf9y7YJWTEXd+eGJI+U=";
   };
 
-  patches = [
-    ./fix-paths.patch
-  ];
-
-  # TODO: switch to substituteAll with placeholder
-  # https://github.com/NixOS/nix/issues/1846
-  postPatch = ''
-    substituteInPlace src/libgpaste/gpaste/gpaste-settings.c \
-      --subst-var-by gschemasCompiled ${glib.makeSchemaPath (placeholder "out") "${finalAttrs.pname}-${finalAttrs.version}"}
-  '';
-
   nativeBuildInputs = [
     gobject-introspection
     meson
@@ -50,18 +53,41 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gjs
+    gcr_4
     glib
-    gtk3
     gtk4
-    gcr_4
     libadwaita
     pango
+
+    # The meson setup hook builds with -Dauto_features=enabled, so the optional
+    # features (history encryption, the SQLite storage backend, remembering the
+    # passphrase in the keyring and the password strength rating) need their
+    # dependencies present.
+    libpwquality
+    libsecret
+    libsodium
+    sqlite
+
+    # The GNOME Shell extension also builds the opt-in in-shell daemon, which
+    # links libmutter; these satisfy libmutter's pkg-config cflags.
+    at-spi2-core # atk
+    graphene
+    gsettings-desktop-schemas
+    lcms2 # required by mutter-clutter
+    libGL # for gl, egl and glesv2
+    libx11
+    libxfixes
+    libxkbcommon
+    libxi
+    mutter
+    pixman
+    wayland # wayland-server
   ];
 
   mesonFlags = [
     (lib.mesonOption "control-center-keybindings-dir" "${placeholder "out"}/share/gnome-control-center/keybindings")
     (lib.mesonOption "dbus-services-dir" "${placeholder "out"}/share/dbus-1/services")
+    (lib.mesonOption "dbus-interfaces-dir" "${placeholder "out"}/share/dbus-1/interfaces")
     (lib.mesonOption "systemd-user-unit-dir" "${placeholder "out"}/etc/systemd/user")
   ];
 
