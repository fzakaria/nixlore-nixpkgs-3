From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_07/12]_gimp:_2.99.14-unstable-2023-03-17_=E2=86=92_3.0.0?= =?utf-8?q?-RC1?=
Date: Tue, 27 Aug 2019 17:00:09 +0000
Message-ID: <67576.patch.328415ccd674@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576/commits/328415ccd674ab237b791aba79ced1e05cd1490a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.gimp.org/news/2023/07/09/gimp-2-99-16-released/
https://www.gimp.org/news/2024/02/21/gimp-2-99-18-released/
https://www.gimp.org/news/2024/11/06/gimp-3-0-RC1-released/
https://github.com/GNOME/gimp/compare/ad7a2e53eb72ef471566fa2d0ce9faeec929fbcf...GIMP_3_0_0_RC1

- gtk-mac-integration dependency removed https://gitlab.gnome.org/GNOME/gimp/-/commit/df4ed9c1ec85117747e41e4540cb75b02284bdbe
- Python plug-in mandatory https://gitlab.gnome.org/GNOME/gimp/-/commit/93cc81281cd12c55139f483d65629be9c31e798d
- Only Lua 5.1 is supported https://gitlab.gnome.org/GNOME/gimp/-/commit/70372975261f2fc89aa9bbf92fe975a7663ef59f
- Fixes gi-docgen and libjxl.

Had to add `adwaita-icon-theme` to `XDG_DATA_DIRS` at check time, or tests would fail:

    Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme Default (gtk-icon-theme-error-quark, 0)

No longer builds on Darwin.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/graphics/gimp/default.nix   | 116 +++++++++++-------
 .../graphics/gimp/fix-isocodes-paths.patch    |  15 ---
 .../gimp/hardcode-plugin-interpreters.patch   |   6 +-
 .../graphics/gimp/plugins/default.nix         |   2 +-
 pkgs/applications/graphics/gimp/wrapper.nix   |   2 +-
 pkgs/by-name/gm/gmic-qt/package.nix           |   2 +-
 6 files changed, 77 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/applications/graphics/gimp/fix-isocodes-paths.patch

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index 899ff62fc827..6ff35b3e59df 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -1,12 +1,14 @@
 {
   stdenv,
   lib,
-  fetchFromGitLab,
+  fetchurl,
+  fetchpatch,
   replaceVars,
   meson,
   ninja,
   pkg-config,
   babl,
+  cfitsio,
   gegl,
   gtk3,
   glib,
@@ -21,6 +23,8 @@
   fontconfig,
   lcms,
   libpng,
+  libiff,
+  libilbm,
   libjpeg,
   libjxl,
   poppler,
@@ -41,6 +45,7 @@
   libxslt,
   gobject-introspection,
   vala,
+  gi-docgen,
   perl,
   appstream-glib,
   desktop-file-utils,
@@ -48,6 +53,7 @@
   glib-networking,
   json-glib,
   libmypaint,
+  llvmPackages,
   gexiv2,
   harfbuzz,
   mypaint-brushes1,
@@ -63,8 +69,6 @@
   desktopToDarwinBundle,
   AppKit,
   Cocoa,
-  gtk-mac-integration-gtk3,
-  unstableGitUpdater,
 }:
 
 let
@@ -76,23 +80,17 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gimp";
-  version = "2.99.14-unstable-2023-03-17";
+  version = "3.0.0-RC1";
 
   outputs = [
     "out"
     "dev"
+    "devdoc"
   ];
 
-  # We should not use fetchFromGitLab because the build system
-  # will complain and mark the build as unsupported when it cannot find
-  # .git directory but downloading the whole repo is jus too much.
-  src = fetchFromGitLab rec {
-    name = "gimp-dev-${rev}"; # to make sure the hash is updated
-    domain = "gitlab.gnome.org";
-    owner = "GNOME";
-    repo = "gimp";
-    rev = "ad7a2e53eb72ef471566fa2d0ce9faeec929fbcf";
-    hash = "sha256-IJMUJc817EDWIRqqkCuwAcSw7gcgCkXxPan5fEq1AO0=";
+  src = fetchurl {
+    url = "https://download.gimp.org/gimp/v${lib.versions.majorMinor finalAttrs.version}/gimp-${finalAttrs.version}.tar.xz";
+    hash = "sha256-s9CyZMXjjnifqvNBcAM5fzJAAUxZx/QX+co705xf+2Y=";
   };
 
   patches = [
@@ -104,6 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Use absolute paths instead of relying on PATH
     # to make sure plug-ins are loaded by the correct interpreter.
+    # TODO: This now only appears to be used on Windows.
     (replaceVars ./hardcode-plugin-interpreters.patch {
       python_interpreter = python.interpreter;
       PYTHON_PATH = null;
@@ -115,12 +114,12 @@ stdenv.mkDerivation (finalAttrs: {
       session_conf = "${dbus.out}/share/dbus-1/session.conf";
     })
 
-    # Since we pass absolute datadirs to Meson, the path is resolved incorrectly.
-    # What is more, even the assumption that iso-codes have the same datadir
-    # subdirectory as GIMP is incorrect. Though, there is not a way to obtain
-    # the correct directory at the moment. There is a MR against isocodes to fix that:
-    # https://salsa.debian.org/iso-codes-team/iso-codes/merge_requests/11
-    ./fix-isocodes-paths.patch
+    # Fix pkg-config file.
+    # https://gitlab.gnome.org/GNOME/gimp/-/merge_requests/2037
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gimp/-/commit/a18e1806dbc9b180aefabb2c0fae43493f1ef14a.patch";
+      hash = "sha256-BUrPm9lB/aiybB2Sd3TKlJ+59ITMZlNUBXJP5ZdLQ44=";
+    })
   ];
 
   nativeBuildInputs =
@@ -135,6 +134,9 @@ stdenv.mkDerivation (finalAttrs: {
       perl
       vala
 
+      # for docs
+      gi-docgen
+
       # for tests
       desktop-file-utils
     ]
@@ -150,6 +152,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       appstream-glib # for library
       babl
+      cfitsio
       gegl
       gtk3
       glib
@@ -164,6 +167,8 @@ stdenv.mkDerivation (finalAttrs: {
       fontconfig
       lcms
       libpng
+      libiff
+      libilbm
       libjpeg
       libjxl
       poppler
@@ -204,9 +209,9 @@ stdenv.mkDerivation (finalAttrs: {
       gjs
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      llvmPackages.openmp
       AppKit
       Cocoa
-      gtk-mac-integration-gtk3
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       libgudev
@@ -215,6 +220,9 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [
     # needed by gimp-3.0.pc
     gegl
+    cairo
+    pango
+    gexiv2
   ];
 
   mesonFlags =
@@ -227,14 +235,10 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.mesonEnable "linux-input" stdenv.hostPlatform.isLinux)
       # Not very important to do downstream, save a dependency.
       "-Dappdata-test=disabled"
-      # Incompatible with version in nixpkgs
-      "-Djpeg-xl=disabled"
-      # Broken references
-      "-Dgi-docgen=disabled"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       "-Dalsa=disabled"
-      "-Djavascript=false"
+      "-Djavascript=disabled"
     ];
 
   doCheck = true;
@@ -243,11 +247,7 @@ stdenv.mkDerivation (finalAttrs: {
     # The check runs before glib-networking is registered
     GIO_EXTRA_MODULES = "${glib-networking}/lib/gio/modules";
 
-    NIX_CFLAGS_COMPILE = toString (
-      [ ]
-      ++ lib.optionals stdenv.cc.isGNU [ "-Wno-error=incompatible-pointer-types" ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [ "-DGDK_OSX_BIG_SUR=16" ]
-    );
+    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-DGDK_OSX_BIG_SUR=16";
 
     # Check if librsvg was built with --disable-pixbuf-loader.
     PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_MODULEDIR = "${librsvg}/${gdk-pixbuf.moduleDir}";
@@ -258,19 +258,46 @@ stdenv.mkDerivation (finalAttrs: {
       app/tests/create_test_env.sh \
       tools/gimp-mkenums
 
-    # Bypass the need for downloading git archive.
-    substitute app/git-version.h.in git-version.h \
-      --subst-var-by GIMP_GIT_VERSION "GIMP_2.99.?-g${builtins.substring 0 10 finalAttrs.src.rev}" \
-      --subst-var-by GIMP_GIT_VERSION_ABBREV "${builtins.substring 0 10 finalAttrs.src.rev}" \
-      --subst-var-by GIMP_GIT_LAST_COMMIT_YEAR "${builtins.head (builtins.match ".+\-unstable-([0-9]{4})-[0-9]{2}-[0-9]{2}" finalAttrs.version)}"
+    # GIMP is executed at build time so we need to fix this.
+    # TODO: Look into if we can fix the interp thing.
+    chmod +x plug-ins/python/{colorxhtml,file-openraster,foggify,gradients-save-as-css,histogram-export,palette-offset,palette-sort,palette-to-gradient,python-eval,spyro-plus}.py
+    patchShebangs \
+      plug-ins/python/{colorxhtml,file-openraster,foggify,gradients-save-as-css,histogram-export,palette-offset,palette-sort,palette-to-gradient,python-eval,spyro-plus}.py
   '';
 
+  preBuild =
+    let
+      librarySuffix =
+        if stdenv.hostPlatform.extensions.library == ".so" then
+          "3.0.so.0"
+        else if stdenv.hostPlatform.extensions.library == ".dylib" then
+          "3.0.0.dylib"
+        else
+          throw "Unsupported library extension ‘${stdenv.hostPlatform.extensions.library}’";
+    in
+    ''
+      # Our gobject-introspection patches make the shared library paths absolute
+      # in the GIR files. When running GIMP in build or check phase, it will try
+      # to use plug-ins, which import GIMP introspection files which will try
+      # to load the GIMP libraries which will not be installed yet.
+      # So we need to replace the absolute path with a local one.
+      # We are using a symlink that will be overridden during installation.
+      mkdir -p "$out/lib"
+      ln -s "$PWD/libgimp/libgimp-${librarySuffix}" \
+        "$PWD/libgimpbase/libgimpbase-${librarySuffix}" \
+        "$PWD/libgimpcolor/libgimpcolor-${librarySuffix}" \
+        "$PWD/libgimpconfig/libgimpconfig-${librarySuffix}" \
+        "$PWD/libgimpmath/libgimpmath-${librarySuffix}" \
+        "$PWD/libgimpmodule/libgimpmodule-${librarySuffix}" \
+        "$out/lib/"
+    '';
+
   preCheck = ''
     # Avoid “Error retrieving accessibility bus address”
     export NO_AT_BRIDGE=1
     # Fix storing recent file list in tests
     export HOME="$TMPDIR"
-    export XDG_DATA_DIRS="${glib.getSchemaDataDirPath gtk3}:$XDG_DATA_DIRS"
+    export XDG_DATA_DIRS="${glib.getSchemaDataDirPath gtk3}:${adwaita-icon-theme}/share:$XDG_DATA_DIRS"
   '';
 
   preFixup = ''
@@ -284,10 +311,15 @@ stdenv.mkDerivation (finalAttrs: {
     }")
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     # The declarations for `gimp-with-plugins` wrapper,
     # used for determining plug-in installation paths
-    majorVersion = "2.99";
+    majorVersion = "${lib.versions.major finalAttrs.version}.0";
     targetLibDir = "lib/gimp/${finalAttrs.passthru.majorVersion}";
     targetDataDir = "share/gimp/${finalAttrs.passthru.majorVersion}";
     targetPluginDir = "${finalAttrs.passthru.targetLibDir}/plug-ins";
@@ -295,12 +327,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     # probably its a good idea to use the same gtk in plugins ?
     gtk = gtk3;
-
-    updateScript = unstableGitUpdater {
-      stableVersion = true;
-      tagPrefix = "GIMP_";
-      tagConverter = "sed s/_/./g";
-    };
   };
 
   meta = with lib; {
@@ -308,7 +334,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.gimp.org/";
     maintainers = with maintainers; [ jtojnar ];
     license = licenses.gpl3Plus;
-    platforms = platforms.unix;
+    platforms = platforms.linux;
     mainProgram = "gimp";
   };
 })
diff --git a/pkgs/applications/graphics/gimp/fix-isocodes-paths.patch b/pkgs/applications/graphics/gimp/fix-isocodes-paths.patch
deleted file mode 100644
index cb10776d4802..000000000000
--- a/pkgs/applications/graphics/gimp/fix-isocodes-paths.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/meson.build b/meson.build
-index 6a19df48a1..3fd77077c1 100644
---- a/meson.build
-+++ b/meson.build
-@@ -924,8 +924,8 @@ endif
- isocodes = dependency('iso-codes', required: false)
- if isocodes.found()
-   isocodes_prefix = isocodes.get_variable(pkgconfig: 'prefix')
--  isocodes_location = isocodes_prefix / get_option('datadir') / 'xml' / 'iso-codes'
--  isocodes_localedir= isocodes_prefix / get_option('datadir') / 'locale'
-+  isocodes_location = isocodes_prefix / 'share' / 'xml' / 'iso-codes'
-+  isocodes_localedir= isocodes_prefix / 'share' / 'locale'
- endif
- conf.set('HAVE_ISO_CODES', isocodes.found())
- 
diff --git a/pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch b/pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch
index 6cb261d84ff0..13e37da3bd24 100644
--- a/pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch
+++ b/pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch
@@ -1,8 +1,8 @@
 --- a/plug-ins/python/pygimp.interp.in
 +++ b/plug-ins/python/pygimp.interp.in
 @@ -2,4 +2,4 @@ python=@PYTHON_PATH@
- python3=@PYTHON_PATH@
- /usr/bin/python=@PYTHON_PATH@
- /usr/bin/python3=@PYTHON_PATH@
+ python3=@PYTHON_PATH@python.exe
+ /usr/bin/python=@PYTHON_PATH@python.exe
+ /usr/bin/python3=@PYTHON_PATH@python.exe
 -:Python:E::py::python3:
 +:Python:E::py::@python_interpreter@:
diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
index 20d57d50941a..9c86343599b1 100644
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -37,7 +37,7 @@ lib.makeScope pkgs.newScope (
       attrs:
       let
         name = attrs.name or "${attrs.pname}-${attrs.version}";
-        pkgConfigMajorVersion = if gimp.majorVersion == "2.0" then "2" else "3";
+        pkgConfigMajorVersion = lib.versions.major gimp.version;
       in
       stdenv.mkDerivation (
         {
diff --git a/pkgs/applications/graphics/gimp/wrapper.nix b/pkgs/applications/graphics/gimp/wrapper.nix
index 2a4e2c3a844b..efac48c2f7e2 100644
--- a/pkgs/applications/graphics/gimp/wrapper.nix
+++ b/pkgs/applications/graphics/gimp/wrapper.nix
@@ -20,7 +20,7 @@ let
     ];
   exeVersion =
     if gimp.majorVersion == "2.0" then lib.versions.majorMinor gimp.version else gimp.majorVersion;
-  majorVersion = if gimp.majorVersion == "2.0" then "2" else "3";
+  majorVersion = lib.versions.major gimp.version;
 
 in
 symlinkJoin {
diff --git a/pkgs/by-name/gm/gmic-qt/package.nix b/pkgs/by-name/gm/gmic-qt/package.nix
index 8e93a53a11e0..629097841c03 100644
--- a/pkgs/by-name/gm/gmic-qt/package.nix
+++ b/pkgs/by-name/gm/gmic-qt/package.nix
@@ -103,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "GMIC_QT_HOST" (
       if variant == "standalone" then
         "none"
-      else if variant == "gimp" && gimp.majorVersion == "2.99" then
+      else if variant == "gimp" && gimp.majorVersion == "3.0" then
         "gimp3"
       else
         variant
