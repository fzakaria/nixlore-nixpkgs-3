From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] stevia: fix word completion & update source URL
Date: Mon, 14 Dec 2026 21:29:01 +0000
Message-ID: <602501.patch.bb3882fae861@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/bb3882fae86179b83342ef78d8ef8235abbf5eb8
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212901.nqHTYhrCLxaEJMBlgjzTA4SgEl2XYLZxJ2oLZgaBfmw@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 ...Check-XDG_DATA_DIRS-for-dictionaries.patch | 49 +++++++++++++++++
 ...Check-XDG_DATA_DIRS-for-dictionaries.patch | 52 +++++++++++++++++++
 pkgs/by-name/st/stevia/package.nix            | 32 +++++++-----
 3 files changed, 119 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/st/stevia/0001-presage-Check-XDG_DATA_DIRS-for-dictionaries.patch
 create mode 100644 pkgs/by-name/st/stevia/0002-hunspell-Check-XDG_DATA_DIRS-for-dictionaries.patch

diff --git a/pkgs/by-name/st/stevia/0001-presage-Check-XDG_DATA_DIRS-for-dictionaries.patch b/pkgs/by-name/st/stevia/0001-presage-Check-XDG_DATA_DIRS-for-dictionaries.patch
new file mode 100644
index 000000000000..c1fbb9240b3e
--- /dev/null
+++ b/pkgs/by-name/st/stevia/0001-presage-Check-XDG_DATA_DIRS-for-dictionaries.patch
@@ -0,0 +1,49 @@
+From e9cf752fd8d53e4de736d95b5c6f6842afa51e1c Mon Sep 17 00:00:00 2001
+From: David Wronek <david.wronek@mainlining.org>
+Date: Tue, 22 Dec 2026 16:30:19 +0100
+Subject: [PATCH 1/2] presage: Check XDG_DATA_DIRS for dictionaries
+
+Signed-off-by: David Wronek <david.wronek@mainlining.org>
+---
+ src/completers/pos-completer-presage.c | 17 +++++++++++++++++
+ 1 file changed, 17 insertions(+)
+
+diff --git a/src/completers/pos-completer-presage.c b/src/completers/pos-completer-presage.c
+index 6d0d90c..18fe09e 100644
+--- a/src/completers/pos-completer-presage.c
++++ b/src/completers/pos-completer-presage.c
+@@ -245,7 +245,9 @@ static char *
+ check_xdgdata_for_ngram_files (const char *dbfile)
+ {
+   g_autofree char *dbpath;
++  const char * const *data_dirs;
+ 
++  /* Check XDG_DATA_HOME first */
+   dbpath = g_build_path (G_DIR_SEPARATOR_S,
+                          g_get_user_data_dir (),
+                          "phosh", "osk", "presage", dbfile,
+@@ -255,6 +257,21 @@ check_xdgdata_for_ngram_files (const char *dbfile)
+     return g_steal_pointer (&dbpath);
+ 
+   g_debug ("No presage data found at '%s'", dbpath);
++
++  /* Check all XDG_DATA_DIRS */
++  data_dirs = g_get_system_data_dirs ();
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
diff --git a/pkgs/by-name/st/stevia/0002-hunspell-Check-XDG_DATA_DIRS-for-dictionaries.patch b/pkgs/by-name/st/stevia/0002-hunspell-Check-XDG_DATA_DIRS-for-dictionaries.patch
new file mode 100644
index 000000000000..07af0cb1d9f1
--- /dev/null
+++ b/pkgs/by-name/st/stevia/0002-hunspell-Check-XDG_DATA_DIRS-for-dictionaries.patch
@@ -0,0 +1,52 @@
+From 8c3f1eba58957ae6fa7c416524624d62a2ca2cb0 Mon Sep 17 00:00:00 2001
+From: David Wronek <david.wronek@mainlining.org>
+Date: Tue, 22 Dec 2026 19:35:26 +0100
+Subject: [PATCH 2/2] hunspell: Check XDG_DATA_DIRS for dictionaries
+
+Signed-off-by: David Wronek <david.wronek@mainlining.org>
+---
+ src/completers/pos-completer-hunspell.c | 22 ++++++++++++++++++++++
+ 1 file changed, 22 insertions(+)
+
+diff --git a/src/completers/pos-completer-hunspell.c b/src/completers/pos-completer-hunspell.c
+index 69f2a0b..0939597 100644
+--- a/src/completers/pos-completer-hunspell.c
++++ b/src/completers/pos-completer-hunspell.c
+@@ -501,6 +501,8 @@ pos_completer_hunspell_find_dict (const char  *lang,
+   g_auto (GStrv) paths = g_strsplit (POS_HUNSPELL_DICT_PATH, ":", -1);
+   g_autofree char *upcase_region = g_ascii_strup (region, -1);
+   g_autofree char *locale = NULL;
++  char *hunspell_dirs[] = {"hunspell", "myspell", NULL};
++  const char * const *data_dirs;
+ 
+   g_assert (lang);
+   g_assert (region);
+@@ -519,5 +521,25 @@ pos_completer_hunspell_find_dict (const char  *lang,
+       return TRUE;
+     }
+   }
++
++  /* Check all XDG_DATA_DIRS */
++  data_dirs = g_get_system_data_dirs ();
++  for (int i = 0; hunspell_dirs[i] != NULL; i++)
++    for (int j = 0; data_dirs[j] != NULL; j++) {
++      g_autofree char *dict = g_strdup_printf ("%s/%s/%s.dic", data_dirs[j],
++                                               hunspell_dirs[i], locale);
++      g_autofree char *aff = g_strdup_printf ("%s/%s/%s.aff", data_dirs[j],
++                                              hunspell_dirs[i], locale);
++
++      if (g_file_test (dict, G_FILE_TEST_EXISTS) &&
++          g_file_test (aff, G_FILE_TEST_EXISTS)) {
++        if (aff_path)
++          *aff_path = g_steal_pointer (&aff);
++        if (dict_path)
++          *dict_path = g_steal_pointer (&dict);
++        return TRUE;
++      }
++    }
++
+   return FALSE;
+ }
+-- 
+2.56.1
+
diff --git a/pkgs/by-name/st/stevia/package.nix b/pkgs/by-name/st/stevia/package.nix
index e68b765e2543..40f8de6a04e9 100644
--- a/pkgs/by-name/st/stevia/package.nix
+++ b/pkgs/by-name/st/stevia/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitLab,
+  fetchurl,
   meson,
   ninja,
   pkg-config,
@@ -9,7 +9,6 @@
   wayland-scanner,
   wrapGAppsHook3,
   appstream,
-  cmake,
   feedbackd,
   fzf,
   uim,
@@ -24,21 +23,17 @@
   libhandy,
   libxkbcommon,
   systemdLibs,
-  nix-update-script,
+  directoryListingUpdater,
   dconf,
+  presage,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "stevia";
   version = "0.59.0";
 
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "World/Phosh";
-    repo = "stevia";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-/yaXYxAQvpaoJqoMI2kP0VnonUpogz4D+eQ7jWAa3gQ=";
-    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
-    forceFetchGit = true;
+  src = fetchurl {
+    url = "https://sources.phosh.mobi/releases/phosh-osk-stevia/phosh-osk-stevia-${finalAttrs.version}.tar.xz";
+    hash = "sha256-l/nUAgG6dY9O9s6mnjb+fJvef7lCukMeLNHWRAxkY48=";
   };
 
   mesonFlags = [
@@ -47,13 +42,18 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dsystemd_user_unit_dir=${placeholder "out"}/lib/systemd/user"
   ];
 
+  patches = [
+    # https://gitlab.gnome.org/World/Phosh/stevia/-/merge_requests/352
+    ./0001-presage-Check-XDG_DATA_DIRS-for-dictionaries.patch
+    ./0002-hunspell-Check-XDG_DATA_DIRS-for-dictionaries.patch
+  ];
+
   postPatch = ''
     patchShebangs --build tools/write-layout-info.py
   '';
 
   nativeBuildInputs = [
     meson
-    cmake
     ninja
     pkg-config
     python3
@@ -71,7 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-devtools
     gnome-desktop
     gtk3
-    hunspell
     libsoup_3
     hunspell
     uim
@@ -80,9 +79,14 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     systemdLibs
     dconf
+    (presage.override { withHunspell = false; })
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = directoryListingUpdater {
+      pname = "phosh-osk-stevia";
+    };
+  };
 
   meta = {
     description = "User friendly on screen keyboard for Phosh";
