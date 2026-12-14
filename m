From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] phosh: miscellaneous fixes & update source URL
Date: Mon, 14 Dec 2026 21:29:03 +0000
Message-ID: <602501.patch.37404d1bac42@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/37404d1bac42282a2a597109a71f12d3f769ef7c
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212903.4J8Th5JK4AukaUnmW_oCEDJ8fTttFEQds8SvfZOH0p4@z>

* Fix JPEG XL wallpapers [1].
* Add myself as maintainer
* Download source from sources.phosh.mobi
* Use directoryListingUpdater for updateScript
* Split outputs
* Drop manually downloading subprojects (included in the tarball)
* Add patch to expose icon directory for plugins
* Update GNOME_SESSION variable name to PHOSH_GNOME_SESSION

[1]:
```
phosh[1895]: '/run/current-system/sw/share/backgrounds/gnome/blendpills-d.jxl' not found in cache
phosh[1895]: Failed to load background image: Unrecognized image file format
```

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ph/phosh/package.nix             | 74 +++++++++----------
 .../ph/phosh/phosh-plugin-icon-dir.patch      | 12 +++
 2 files changed, 49 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/ph/phosh/phosh-plugin-icon-dir.patch

diff --git a/pkgs/by-name/ph/phosh/package.nix b/pkgs/by-name/ph/phosh/package.nix
index 4c1c8d8caac5..30685a1dbf8a 100644
--- a/pkgs/by-name/ph/phosh/package.nix
+++ b/pkgs/by-name/ph/phosh/package.nix
@@ -7,11 +7,12 @@
   evince,
   evolution-data-server,
   feedbackd,
-  fetchFromGitLab,
+  fetchzip,
   gcr_3,
   gi-docgen,
   glib,
   gmobile,
+  gnome,
   gnome-bluetooth,
   gnome-control-center,
   gnome-desktop,
@@ -23,13 +24,15 @@
   libadwaita,
   libgudev,
   libhandy,
+  libjxl,
+  librsvg,
   libsecret,
   libxkbcommon,
   meson,
   modemmanager,
   networkmanager,
   ninja,
-  nix-update-script,
+  directoryListingUpdater,
   nixosTests,
   pam,
   phoc,
@@ -44,43 +47,28 @@
   upower,
   wayland,
   wayland-scanner,
+  webp-pixbuf-loader,
   wrapGAppsHook4,
   xvfb-run,
 }:
-
-let
-  # Derived from subprojects/libcall-ui.wrap
-  libcall-ui = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    group = "World";
-    owner = "Phosh";
-    repo = "libcall-ui";
-    tag = "v0.1.5";
-    hash = "sha256-4lSTwSRZditK51N/4s3tmIOgffe5+WyKxVq2IGqWRn4=";
-  };
-
-  # Derived from subprojects/gvc.wrap
-  gvc = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "GNOME";
-    repo = "libgnome-volume-control";
-    rev = "0a4eda0cdc2deb352bebc70ec697c42af46094e4";
-    hash = "sha256-4s9S6m/rcroR38FSnLeWKZhnym4KROfibgRCjpGMKpY=";
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "phosh";
   version = "0.59.0";
 
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    group = "World";
-    owner = "Phosh";
-    repo = "phosh";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-C2vnZYaR7i3z+IRRuYD8XK9D0i2oEQF9P/gU+pJJ4/c=";
+  src = fetchzip {
+    url = "https://sources.phosh.mobi/releases/phosh/phosh-${finalAttrs.version}.tar.xz";
+    hash = "sha256-gt+0va0SbUhbUKc2kWWEpRg1TIHZhw7/q5Z1FcgCEi4=";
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
@@ -133,11 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
   # Temporarily disabled - Test is broken (SIGABRT)
   doCheck = false;
 
-  postPatch = ''
-    ln -s ${libcall-ui} subprojects/libcall-ui
-    ln -s ${gvc} subprojects/gvc
-  '';
-
   mesonFlags = [
     "-Dcompositor=${phoc}/bin/phoc"
     # Save some time building if tests are disabled
@@ -158,18 +141,34 @@ stdenv.mkDerivation (finalAttrs: {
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
 
   passthru = {
     providedSessions = [ "phosh" ];
     tests.phosh = nixosTests.phosh;
-    updateScript = nix-update-script { };
+    updateScript = directoryListingUpdater {
+      pname = "phosh";
+    };
   };
 
   meta = {
@@ -180,6 +179,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       zhaofengli
       armelclo
+      ungeskriptet
     ];
     platforms = lib.platforms.linux;
     mainProgram = "phosh-session";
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
