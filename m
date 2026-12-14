From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] phosh-mobile-settings: refactor
Date: Mon, 14 Dec 2026 21:29:07 +0000
Message-ID: <602501.patch.bcc1d3133d14@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/bcc1d3133d145c297eb6b56c1501147bbe798d35
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212907.NX4i7K0O7YNirlt34Ans4JpRquj4EVQJyQ08Rp0mHxg@z>

* Fix OSK completers & layouts options by setting datadir
* Download source from sources.phosh.mobi
* Use directoryListingUpdater for updateScript
* Move to pkgs/by-name
* Add myself as maintainer
* Fix missing icons

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../phosh/phosh-mobile-settings.nix           | 147 ------------------
 .../get-icon-dir-from-pkgconfig.patch         |  13 ++
 .../glib-compile-schemas.patch                |  14 ++
 .../ph/phosh-mobile-settings/package.nix      | 124 +++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 5 files changed, 151 insertions(+), 151 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
 create mode 100644 pkgs/by-name/ph/phosh-mobile-settings/get-icon-dir-from-pkgconfig.patch
 create mode 100644 pkgs/by-name/ph/phosh-mobile-settings/glib-compile-schemas.patch
 create mode 100644 pkgs/by-name/ph/phosh-mobile-settings/package.nix

diff --git a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
deleted file mode 100644
index df67aaab365f..000000000000
--- a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
+++ /dev/null
@@ -1,147 +0,0 @@
-{
-  accountsservice,
-  appstream,
-  cmake,
-  desktop-file-utils,
-  feedbackd,
-  fetchFromGitLab,
-  glib,
-  gmobile,
-  gnome-desktop,
-  gobject-introspection,
-  gsound,
-  gst_all_1,
-  gtk4,
-  json-glib,
-  lib,
-  libadwaita,
-  libportal,
-  libportal-gtk4,
-  libpulseaudio,
-  libyaml,
-  lm_sensors,
-  meson,
-  mobile-broadband-provider-info,
-  modemmanager,
-  networkmanager,
-  ninja,
-  nix-update-script,
-  nixosTests,
-  phoc,
-  phosh,
-  pkg-config,
-  polkit,
-  stdenv,
-  stevia,
-  wayland-protocols,
-  wayland-scanner,
-  wrapGAppsHook4,
-}:
-
-let
-  # Derived from subprojects/gvc.wrap
-  gvc = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "guidog";
-    repo = "libgnome-volume-control";
-    rev = "d2442f455844e5292cb4a74ffc66ecc8d7595a9f";
-    hash = "sha256-10n441b7m/mvQRdrmEsxGxqjKUWzjGvnzJy256NZN5s=";
-  };
-  # Derived from subprojects/glibcellbroadcast.wrap
-  libcellbroadcast = fetchFromGitLab {
-    domain = "gitlab.freedesktop.org";
-    owner = "devrtz";
-    repo = "cellbroadcastd";
-    tag = "v0.0.3";
-    hash = "sha256-QMx/E631aWJIwvRDbzyrO9K+7xdd54ZbiE4Eoune3Co=";
-  };
-  # Derived from subprojects/libcellbroadcast/subprojects/gvdb.wrap
-  gvdb = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "GNOME";
-    repo = "gvdb";
-    rev = "c6f2359cc1d00f16e0a0e2527fa0bc1882b8b5ab";
-    hash = "sha256-FQPctq+fj6du0sBawaJxtO0PRO0KIHHhdA2jh24Yacw=";
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "phosh-mobile-settings";
-  version = "0.59.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    group = "World";
-    owner = "Phosh";
-    repo = "phosh-mobile-settings";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-3n/HIaN3sibnhTXqFlHVvtdtmtiQ5X+/a7hn0+6iJ/E=";
-  };
-
-  nativeBuildInputs = [
-    appstream
-    glib.dev
-    gobject-introspection
-    meson
-    ninja
-    phosh
-    pkg-config
-    wayland-scanner
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    accountsservice
-    cmake
-    desktop-file-utils
-    feedbackd
-    gmobile
-    gnome-desktop
-    gsound
-    gst_all_1.gst-plugins-base
-    gtk4
-    json-glib
-    libadwaita
-    libportal
-    libportal-gtk4
-    libpulseaudio
-    libyaml
-    lm_sensors
-    mobile-broadband-provider-info
-    modemmanager
-    networkmanager
-    phoc
-    polkit
-    stevia
-    wayland-protocols
-  ];
-
-  postPatch = ''
-    ln -s ${gvc} subprojects/gvc
-    ln -s ${libcellbroadcast} subprojects/libcellbroadcast
-    ln -s ${gvdb} subprojects/gvdb
-  '';
-
-  postInstall = ''
-    # this is optional, but without it phosh-mobile-settings won't know about lock screen plugins
-    ln -s '${phosh}/lib/phosh' "$out/lib/phosh"
-    glib-compile-schemas "$out/share/glib-2.0/schemas"
-  '';
-
-  passthru = {
-    tests.phosh = nixosTests.phosh;
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Settings app for mobile specific things";
-    mainProgram = "phosh-mobile-settings";
-    homepage = "https://gitlab.gnome.org/World/Phosh/phosh-mobile-settings";
-    changelog = "https://gitlab.gnome.org/World/Phosh/phosh-mobile-settings/-/blob/v${finalAttrs.version}/debian/changelog";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      rvl
-      armelclo
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/ph/phosh-mobile-settings/get-icon-dir-from-pkgconfig.patch b/pkgs/by-name/ph/phosh-mobile-settings/get-icon-dir-from-pkgconfig.patch
new file mode 100644
index 000000000000..b2ebeb4e9451
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-mobile-settings/get-icon-dir-from-pkgconfig.patch
@@ -0,0 +1,13 @@
+diff --git a/meson.build b/meson.build
+index 3d7e04f..af15693 100644
+--- a/meson.build
++++ b/meson.build
+@@ -182,7 +182,7 @@ config_h.set_quoted(
+ )
+ config_h.set_quoted(
+   'MOBILE_SETTINGS_PHOSH_PLUGINS_ICON_DIR',
+-  datadir / 'phosh' / 'plugins' / 'icons',
++  phosh_plugins_dep.get_variable(pkgconfig: 'phosh_plugin_icon_dir'),
+ )
+ config_h.set_quoted('MOBILE_SETTINGS_OSK_LAYOUTS', datadir / 'phosh-osk-stevia' / 'layouts.json')
+ config_h.set_quoted(
diff --git a/pkgs/by-name/ph/phosh-mobile-settings/glib-compile-schemas.patch b/pkgs/by-name/ph/phosh-mobile-settings/glib-compile-schemas.patch
new file mode 100644
index 000000000000..46b18c5a4d0a
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-mobile-settings/glib-compile-schemas.patch
@@ -0,0 +1,14 @@
+diff --git a/meson.build b/meson.build
+index 8f11789..3d7e04f 100644
+--- a/meson.build
++++ b/meson.build
+@@ -222,4 +222,8 @@ summary(
+   bool_yn: true,
+ )
+ 
+-gnome.post_install(gtk_update_icon_cache: true, update_desktop_database: true)
++gnome.post_install(
++  glib_compile_schemas: true,
++  gtk_update_icon_cache: true,
++  update_desktop_database: true,
++)
diff --git a/pkgs/by-name/ph/phosh-mobile-settings/package.nix b/pkgs/by-name/ph/phosh-mobile-settings/package.nix
new file mode 100644
index 000000000000..903fc1bccf3a
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-mobile-settings/package.nix
@@ -0,0 +1,124 @@
+{
+  accountsservice,
+  appstream,
+  cellbroadcastd,
+  desktop-file-utils,
+  directoryListingUpdater,
+  feedbackd,
+  fetchzip,
+  glib,
+  gmobile,
+  gnome-desktop,
+  gobject-introspection,
+  gsound,
+  gst_all_1,
+  gtk4,
+  json-glib,
+  lib,
+  libadwaita,
+  libportal,
+  libportal-gtk4,
+  libpulseaudio,
+  libyaml,
+  lm_sensors,
+  meson,
+  networkmanager,
+  ninja,
+  nixosTests,
+  phoc,
+  phosh,
+  pkg-config,
+  polkit,
+  stdenv,
+  stevia,
+  wayland-protocols,
+  wayland-scanner,
+  wrapGAppsHook4,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "phosh-mobile-settings";
+  version = "0.59.0";
+
+  src = fetchzip {
+    url = "https://sources.phosh.mobi/releases/phosh-mobile-settings/phosh-mobile-settings-${finalAttrs.version}.tar.xz";
+    hash = "sha256-W8iTjNq+GZq1XgUF3ynhnBBCKR00jqiQSEl8SoF7+ME=";
+  };
+
+  patches = [
+    ./get-icon-dir-from-pkgconfig.patch
+    # https://gitlab.gnome.org/World/Phosh/phosh-mobile-settings/-/merge_requests/419
+    ./glib-compile-schemas.patch
+  ];
+
+  postPatch = ''
+    # TODO: find proper fix for upstream?
+    substituteInPlace meson.build \
+      --replace-fail \
+      "datadir / 'phosh-osk-stevia' / 'layouts.json'" \
+      "'/run/current-system/sw/share/phosh-osk-stevia/layouts.json'" \
+      --replace-fail \
+      "datadir / 'phosh-osk-stevia' / 'completers'" \
+      "'/run/current-system/sw/share/phosh-osk-stevia/completers'"
+
+  '';
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    appstream
+    desktop-file-utils
+    gobject-introspection
+    meson
+    ninja
+    phoc
+    pkg-config
+    wayland-scanner
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    accountsservice
+    cellbroadcastd
+    feedbackd
+    glib
+    gmobile
+    gnome-desktop
+    gsound
+    gst_all_1.gst-plugins-base
+    gtk4
+    json-glib
+    libadwaita
+    libportal
+    libportal-gtk4
+    libpulseaudio
+    libyaml
+    lm_sensors
+    networkmanager
+    phoc
+    phosh
+    polkit
+    stevia
+    wayland-protocols
+  ];
+
+  passthru = {
+    tests.phosh = nixosTests.phosh;
+    updateScript = directoryListingUpdater { };
+  };
+
+  meta = {
+    description = "Settings app for mobile specific things";
+    mainProgram = "phosh-mobile-settings";
+    homepage = "https://gitlab.gnome.org/World/Phosh/phosh-mobile-settings";
+    changelog = "https://gitlab.gnome.org/World/Phosh/phosh-mobile-settings/-/blob/v${finalAttrs.version}/debian/changelog";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      rvl
+      armelclo
+      ungeskriptet
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd7dd1a0f3f9..4656153f5203 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2367,10 +2367,6 @@ with pkgs;
 
   pdfminer = with python3Packages; toPythonApplication pdfminer-six;
 
-  phosh-mobile-settings =
-    callPackage ../applications/window-managers/phosh/phosh-mobile-settings.nix
-      { };
-
   inherit (callPackages ../tools/security/pinentry { })
     pinentry-curses
     pinentry-emacs
