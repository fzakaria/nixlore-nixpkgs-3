From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] stevia: add presage word completion support
Date: Mon, 14 Dec 2026 21:29:04 +0000
Message-ID: <602501.patch.79332d2266eb@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/79332d2266eb97715ff9c02e22174c141e0bfdd3
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove duplicate hunspell in buildInputs.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 ...G_DATA_DIRS-for-dictionaries-as-well.patch |  47 ++++++++
 pkgs/by-name/st/stevia/package.nix            | 108 ++++--------------
 pkgs/by-name/st/stevia/unwrapped.nix          | 101 ++++++++++++++++
 3 files changed, 171 insertions(+), 85 deletions(-)
 create mode 100644 pkgs/by-name/st/stevia/0001-presage-Check-XDG_DATA_DIRS-for-dictionaries-as-well.patch
 create mode 100644 pkgs/by-name/st/stevia/unwrapped.nix

diff --git a/pkgs/by-name/st/stevia/0001-presage-Check-XDG_DATA_DIRS-for-dictionaries-as-well.patch b/pkgs/by-name/st/stevia/0001-presage-Check-XDG_DATA_DIRS-for-dictionaries-as-well.patch
new file mode 100644
index 000000000000..1f2671bc63bc
--- /dev/null
+++ b/pkgs/by-name/st/stevia/0001-presage-Check-XDG_DATA_DIRS-for-dictionaries-as-well.patch
@@ -0,0 +1,47 @@
+From 8ba9b3daac1befcf49bfc9a57224b0017136467b Mon Sep 17 00:00:00 2001
+From: David Wronek <david.wronek@mainlining.org>
+Date: Tue, 22 Dec 2026 16:30:19 +0100
+Subject: [PATCH] presage: Check XDG_DATA_DIRS for dictionaries as well
+
+Signed-off-by: David Wronek <david.wronek@mainlining.org>
+---
+ src/completers/pos-completer-presage.c | 16 ++++++++++++++++
+ 1 file changed, 16 insertions(+)
+
+diff --git a/src/completers/pos-completer-presage.c b/src/completers/pos-completer-presage.c
+index 6d0d90c..3963ae2 100644
+--- a/src/completers/pos-completer-presage.c
++++ b/src/completers/pos-completer-presage.c
+@@ -246,6 +246,7 @@ check_xdgdata_for_ngram_files (const char *dbfile)
+ {
+   g_autofree char *dbpath;
+ 
++  /* Check XDG_DATA_HOME first */
+   dbpath = g_build_path (G_DIR_SEPARATOR_S,
+                          g_get_user_data_dir (),
+                          "phosh", "osk", "presage", dbfile,
+@@ -255,6 +256,21 @@ check_xdgdata_for_ngram_files (const char *dbfile)
+     return g_steal_pointer (&dbpath);
+ 
+   g_debug ("No presage data found at '%s'", dbpath);
++
++  /* Check all XDG_DATA_DIRS */
++  const char * const *data_dirs = g_get_system_data_dirs ();
++  for (int i = 0; data_dirs[i] != NULL; i++) {
++    dbpath = g_build_path (G_DIR_SEPARATOR_S,
++                           data_dirs[i],
++                           "phosh", "osk", "presage", dbfile,
++                           NULL);
++
++    if (g_file_test (dbpath, G_FILE_TEST_EXISTS))
++      return g_steal_pointer (&dbpath);
++
++    g_debug ("No presage data found at '%s'", dbpath);
++  }
++
+   return NULL;
+ }
+ 
+-- 
+2.56.1
+
diff --git a/pkgs/by-name/st/stevia/package.nix b/pkgs/by-name/st/stevia/package.nix
index 5c599cfe5a7a..0027055e1613 100644
--- a/pkgs/by-name/st/stevia/package.nix
+++ b/pkgs/by-name/st/stevia/package.nix
@@ -1,98 +1,36 @@
 {
-  lib,
-  stdenv,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  wayland-scanner,
+  stdenvNoCC,
+  callPackage,
   wrapGAppsHook3,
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
+  lndir,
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
+stdenvNoCC.mkDerivation {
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
+  dontUnpack = true;
 
   nativeBuildInputs = [
-    meson
-    cmake
-    ninja
-    pkg-config
-    python3
-    wayland-scanner
+    lndir
     wrapGAppsHook3
   ];
 
   buildInputs = [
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
+    oskData
+  ] ++ stevia-unwrapped.buildInputs;
 
-  passthru = {
-    updateScript = directoryListingUpdater {
-      pname = "phosh-osk-stevia";
-    };
-  };
+  installPhase = ''
+    mkdir -p "$out"
+    lndir ${stevia-unwrapped} "$out"
+    rm -rf "$out"/lib/systemd/user
+  '';
 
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
index 000000000000..babfc12c0235
--- /dev/null
+++ b/pkgs/by-name/st/stevia/unwrapped.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  wayland-scanner,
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
+  patches = [
+    ./0001-presage-Check-XDG_DATA_DIRS-for-dictionaries-as-well.patch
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
