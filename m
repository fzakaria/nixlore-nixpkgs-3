From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] stevia: add presage word completion support
Date: Mon, 14 Dec 2026 21:29:04 +0000
Message-ID: <602501.patch.c3869db701c5@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/c3869db701c59f7639a143e607a0a637e260dc27
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove duplicate hunspell in buildInputs.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/st/stevia/package.nix   | 108 ++++-----------------------
 pkgs/by-name/st/stevia/unwrapped.nix |  99 ++++++++++++++++++++++++
 2 files changed, 115 insertions(+), 92 deletions(-)
 create mode 100644 pkgs/by-name/st/stevia/unwrapped.nix

diff --git a/pkgs/by-name/st/stevia/package.nix b/pkgs/by-name/st/stevia/package.nix
index 5c599cfe5a7a..0dd17d236a5c 100644
--- a/pkgs/by-name/st/stevia/package.nix
+++ b/pkgs/by-name/st/stevia/package.nix
@@ -1,98 +1,22 @@
 {
-  lib,
-  stdenv,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  wayland-scanner,
-  wrapGAppsHook3,
-  appstream,
-  cmake,
-  feedbackd,
-  fzf,
-  uim,
-  glib,
-  gmobile,
-  gst_all_1,
-  gnome-desktop,
-  libsoup_3,
-  gtk3,
-  hunspell,
-  json-glib,
-  libhandy,
-  libxkbcommon,
-  systemdLibs,
-  directoryListingUpdater,
-  dconf,
+  symlinkJoin,
+  callPackage,
+  phosh-osk-data,
+  languages ? phosh-osk-data.languages,
 }:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "stevia";
-  version = "0.59.0";
+let
+  oskData = phosh-osk-data.override { inherit languages; };
+  stevia-unwrapped = callPackage ./unwrapped.nix { };
+in
+symlinkJoin {
+  inherit (stevia-unwrapped) pname version meta;
 
-  src = fetchurl {
-    url = "https://sources.phosh.mobi/releases/phosh-osk-stevia/phosh-osk-stevia-${finalAttrs.version}.tar.xz";
-    hash = "sha256-l/nUAgG6dY9O9s6mnjb+fJvef7lCukMeLNHWRAxkY48=";
-  };
-
-  mesonFlags = [
-    "-Dgovarnam=disabled" # Isn't packaged as of now
-    "-Dc_args=-I${glib.dev}/include/gio-unix-2.0"
-    "-Dsystemd_user_unit_dir=${placeholder "out"}/lib/systemd/user"
-  ];
-
-  postPatch = ''
-    patchShebangs --build tools/write-layout-info.py
-  '';
-
-  nativeBuildInputs = [
-    meson
-    cmake
-    ninja
-    pkg-config
-    python3
-    wayland-scanner
-    wrapGAppsHook3
+  paths = [
+    stevia-unwrapped
+    oskData
   ];
 
-  buildInputs = [
-    appstream
-    feedbackd
-    fzf
-    glib.dev
-    gmobile
-    gst_all_1.gstreamer
-    gst_all_1.gst-devtools
-    gnome-desktop
-    gtk3
-    hunspell
-    libsoup_3
-    hunspell
-    uim
-    json-glib
-    libhandy
-    libxkbcommon
-    systemdLibs
-    dconf
-  ];
-
-  passthru = {
-    updateScript = directoryListingUpdater {
-      pname = "phosh-osk-stevia";
-    };
-  };
-
-  meta = {
-    description = "User friendly on screen keyboard for Phosh";
-    homepage = "https://gitlab.gnome.org/World/Phosh/stevia";
-    changelog = "https://gitlab.gnome.org/World/Phosh/stevia/-/releases/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      ungeskriptet
-      armelclo
-    ];
-    mainProgram = "phosh-osk-stevia";
+  passthru = stevia-unwrapped.passthru // {
+    unwrapped = stevia-unwrapped;
   };
-})
+}
diff --git a/pkgs/by-name/st/stevia/unwrapped.nix b/pkgs/by-name/st/stevia/unwrapped.nix
new file mode 100644
index 000000000000..75f4fcf0c3a5
--- /dev/null
+++ b/pkgs/by-name/st/stevia/unwrapped.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  wayland-scanner,
+  wrapGAppsHook3,
+  appstream,
+  cmake,
+  feedbackd,
+  fzf,
+  uim,
+  glib,
+  gmobile,
+  gst_all_1,
+  gnome-desktop,
+  libsoup_3,
+  gtk3,
+  hunspell,
+  json-glib,
+  libhandy,
+  libxkbcommon,
+  presage,
+  systemdLibs,
+  directoryListingUpdater,
+  dconf,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "stevia";
+  version = "0.59.0";
+
+  src = fetchurl {
+    url = "https://sources.phosh.mobi/releases/phosh-osk-stevia/phosh-osk-stevia-${finalAttrs.version}.tar.xz";
+    hash = "sha256-l/nUAgG6dY9O9s6mnjb+fJvef7lCukMeLNHWRAxkY48=";
+  };
+
+  mesonFlags = [
+    "-Dgovarnam=disabled" # Isn't packaged as of now
+    "-Dc_args=-I${glib.dev}/include/gio-unix-2.0"
+    "-Dsystemd_user_unit_dir=${placeholder "out"}/lib/systemd/user"
+  ];
+
+  postPatch = ''
+    patchShebangs --build tools/write-layout-info.py
+  '';
+
+  nativeBuildInputs = [
+    meson
+    cmake
+    ninja
+    pkg-config
+    python3
+    wayland-scanner
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    appstream
+    feedbackd
+    fzf
+    glib.dev
+    gmobile
+    gst_all_1.gstreamer
+    gst_all_1.gst-devtools
+    gnome-desktop
+    gtk3
+    libsoup_3
+    hunspell
+    uim
+    json-glib
+    libhandy
+    libxkbcommon
+    (presage.override { withHunspell = false; })
+    systemdLibs
+    dconf
+  ];
+
+  passthru = {
+    updateScript = directoryListingUpdater {
+      pname = "phosh-osk-stevia";
+    };
+  };
+
+  meta = {
+    description = "User friendly on screen keyboard for Phosh";
+    homepage = "https://gitlab.gnome.org/World/Phosh/stevia";
+    changelog = "https://gitlab.gnome.org/World/Phosh/stevia/-/releases/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      ungeskriptet
+      armelclo
+    ];
+    mainProgram = "phosh-osk-stevia";
+  };
+})
