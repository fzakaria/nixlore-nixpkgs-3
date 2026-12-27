From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ibus: 1.5.34 -> 1.5.35
Date: Sun, 27 Dec 2026 15:46:23 +0000
Message-ID: <608107.patch.6214d85d162c@nixpkgs.nixlore.dev>
In-Reply-To: <608107@nixpkgs.nixlore.dev>
References: <608107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608107/commits/6214d85d162c96a1d6a91689a9cd8589327cd73c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has changed the default build system from Autotools to Meson.
This commit migrates the configuration over to meson.

Additional changes:
- enabled __structuredAttrs
- replaces patches to match the current version.
  - remove patch for configure.ac
  - add patch to set the correct install paths for installedTests
  - backport patch from PR to fix undefined variable error in meson for
ibusMinimal. https://github.com/ibus/ibus/pull/2989

Assisted-By: pi (gpt-6.1-sol)
(cherry picked from commit fc72d66bd8fdf1ea7162983d7022b1b38e3f0fa0)
---
 .../ib/ibus/build-without-dbus-launch.patch   |   6 +-
 pkgs/by-name/ib/ibus/fix-paths.patch          |  52 -----
 ...ialize-optional-dependency-variables.patch |  35 ++++
 .../ib/ibus/installed-tests-paths.patch       |  82 ++++++++
 pkgs/by-name/ib/ibus/package.nix              | 190 +++++++-----------
 .../by-name/ib/ibus/system-compose-path.patch |  11 +
 6 files changed, 209 insertions(+), 167 deletions(-)
 delete mode 100644 pkgs/by-name/ib/ibus/fix-paths.patch
 create mode 100644 pkgs/by-name/ib/ibus/initialize-optional-dependency-variables.patch
 create mode 100644 pkgs/by-name/ib/ibus/installed-tests-paths.patch
 create mode 100644 pkgs/by-name/ib/ibus/system-compose-path.patch

diff --git a/pkgs/by-name/ib/ibus/build-without-dbus-launch.patch b/pkgs/by-name/ib/ibus/build-without-dbus-launch.patch
index cff6787667fa..2e8abd9d6089 100644
--- a/pkgs/by-name/ib/ibus/build-without-dbus-launch.patch
+++ b/pkgs/by-name/ib/ibus/build-without-dbus-launch.patch
@@ -2,7 +2,7 @@ diff --git a/data/dconf/make-dconf-override-db.sh b/data/dconf/make-dconf-overri
 index 32cb1530..375baa41 100755
 --- a/data/dconf/make-dconf-override-db.sh
 +++ b/data/dconf/make-dconf-override-db.sh
-@@ -12,15 +12,6 @@ export XDG_CACHE_HOME="$TMPDIR/cache"
+@@ -26,15 +26,6 @@ export XDG_CACHE_HOME="$TMPDIR/cache"
  export GSETTINGS_SCHEMA_DIR="$TMPDIR/schemas"
  mkdir -p $XDG_CONFIG_HOME $XDG_CACHE_HOME $GSETTINGS_SCHEMA_DIR
  
@@ -16,9 +16,9 @@ index 32cb1530..375baa41 100755
 -}
 -
  # in case that schema is not installed on the system
- glib-compile-schemas --targetdir "$GSETTINGS_SCHEMA_DIR" "$PWD"
+ glib-compile-schemas --targetdir "$GSETTINGS_SCHEMA_DIR" "$SRCDIR"
  
-@@ -57,5 +48,3 @@ if [ -d $TMPDIR/cache/gvfs ] ; then
+@@ -71,5 +62,3 @@ if [ -d $TMPDIR/cache/gvfs ] ; then
      umount $TMPDIR/cache/gvfs
  fi
  rm -rf $TMPDIR
diff --git a/pkgs/by-name/ib/ibus/fix-paths.patch b/pkgs/by-name/ib/ibus/fix-paths.patch
deleted file mode 100644
index a97f22171c1e..000000000000
--- a/pkgs/by-name/ib/ibus/fix-paths.patch
+++ /dev/null
@@ -1,52 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index a3cdb2da..cade9466 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -531,12 +531,12 @@
-     PKG_CHECK_MODULES(PYTHON, [pygobject-3.0 >= $PYGOBJECT_REQUIRED])
- 
-     if test x"$pyoverridesdir" = x""; then
--        pyoverridesdir=`$PYTHON -c "import gi; print(gi._overridesdir)"`
-+        pyoverridesdir="$prefix/@pythonSitePackages@/gi/overrides"
-     fi
-     AC_SUBST(pyoverridesdir)
- 
-     if test x"$enable_python2" = x"yes"; then
--        py2overridesdir=`$PYTHON2 -c "import gi; print(gi._overridesdir)"`
-+        py2overridesdir="$prefix/@pythonSitePackages@/gi/overrides"
-         AC_SUBST(py2overridesdir)
-     fi
- fi
-@@ -502,7 +502,7 @@ if test x"$enable_python_library" = x"yes"; then
-     PYTHON2_VERSION=`$PYTHON2 -c "import sys; sys.stdout.write(sys.version[[:3]])"`
-     PYTHON2_LIBDIR="$PYTHON2_PREFIX/lib/python$PYTHON2_VERSION"
-     python2dir="$PYTHON2_LIBDIR/site-packages"
--    pkgpython2dir="$python2dir/ibus"
-+    pkgpython2dir="$prefix/@pythonSitePackages@/ibus"
-     AC_SUBST(pkgpython2dir)
- else
-     enable_python_library="no (disabled, use --enable-python-library to enable)"
-diff --git a/data/dconf/Makefile.am b/data/dconf/Makefile.am
-index 5360f033..6d5e726f 100644
---- a/data/dconf/Makefile.am
-+++ b/data/dconf/Makefile.am
-@@ -50,7 +50,7 @@ man_5dir = $(mandir)/man5
- 
- install-data-hook:
- 	if test -z "$(DESTDIR)"; then \
--	    dconf update; \
-+	    true; \
- 	fi
- 
- EXTRA_DIST = \
-diff --git a/setup/ibus-setup.in b/setup/ibus-setup.in
-index 474ce8a8..ee30808e 100644
---- a/setup/ibus-setup.in
-+++ b/setup/ibus-setup.in
-@@ -27,5 +27,5 @@ export IBUS_PREFIX=@prefix@
- export IBUS_DATAROOTDIR=@datarootdir@
- export IBUS_LOCALEDIR=@localedir@
- export IBUS_LIBEXECDIR=${libexecdir}
--exec ${PYTHON:-@PYTHON@} @prefix@/share/ibus/setup/main.py "$@"
-+exec @pythonInterpreter@ @prefix@/share/ibus/setup/main.py "$@"
- 
diff --git a/pkgs/by-name/ib/ibus/initialize-optional-dependency-variables.patch b/pkgs/by-name/ib/ibus/initialize-optional-dependency-variables.patch
new file mode 100644
index 000000000000..a3f2b0474d90
--- /dev/null
+++ b/pkgs/by-name/ib/ibus/initialize-optional-dependency-variables.patch
@@ -0,0 +1,35 @@
+From c289671609d114453a710a12621a7644b120a916 Mon Sep 17 00:00:00 2001
+From: Shogo Takata <shogo-takata@st.go.tuat.ac.jp>
+Date: Thu, 19 Nov 2026 00:31:31 +0900
+Subject: [PATCH] meson: Initialize optional dependency variables
+ unconditionally
+
+Initialize pyoverridesdir and introspection_args even when their optional dependencies are unavailable, since the configuration summary references both variables unconditionally.
+
+Assisted-By: pi (gpt-6.1-sol)
+---
+ meson.build | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/meson.build b/meson.build
+index afcb75444..a2d7a5674 100644
+--- a/meson.build
++++ b/meson.build
+@@ -220,6 +220,7 @@ endif
+ introspection_dep = dependency('gobject-introspection-1.0', version: '>= 0.6.8',
+                                required: get_option('introspection'))
+ enable_introspection = introspection_dep.found()
++introspection_args = []
+ if enable_introspection
+   introspection_args = [ '--warn-all', ]
+   if introspection_dep.version().version_compare('>=1.83.2')
+@@ -237,8 +238,8 @@ endif
+ pygobject_dep = dependency('pygobject-3.0', version: '>= 3.0.0',
+                            required: false)
+ enable_pygobject = pygobject_dep.found()
++pyoverridesdir = get_option('python-overrides-dir')
+ if enable_pygobject
+-  pyoverridesdir = get_option('python-overrides-dir')
+   if pyoverridesdir == ''
+     pyoverridesdir = run_command(python.full_path(), '-c',
+                                  'import gi; print(gi._overridesdir)',
diff --git a/pkgs/by-name/ib/ibus/installed-tests-paths.patch b/pkgs/by-name/ib/ibus/installed-tests-paths.patch
new file mode 100644
index 000000000000..09866fea6cf2
--- /dev/null
+++ b/pkgs/by-name/ib/ibus/installed-tests-paths.patch
@@ -0,0 +1,82 @@
+diff --git a/meson.options b/meson.options
+--- a/meson.options
++++ b/meson.options
+@@ -17,6 +17,11 @@
+   type: 'boolean',
+   value: false,
+   description: 'Enable to install tests`',
++)
++option('installed-tests-prefix',
++  type: 'string',
++  value: '',
++  description: 'Installation prefix for installed tests',
+ )
+ option('xim',
+   type: 'feature',
+diff --git a/src/tests/meson.build b/src/tests/meson.build
+--- a/src/tests/meson.build
++++ b/src/tests/meson.build
+@@ -1,8 +1,10 @@
+-# Need get_option('prefix') for configuration()
+-test_execsdir = \
+-  get_option('prefix') / get_option('libexecdir') / 'installed-tests' / 'ibus'
+-test_sourcesdir = \
+-  get_option('prefix') / get_option('datadir') / 'installed-tests' / 'ibus'
++# Keep test executables, helpers, and data in the same installation prefix.
++test_prefix = get_option('installed-tests-prefix')
++test_bindir = test_prefix / 'bin'
++test_libexecdir = test_prefix / 'libexec'
++test_datadir = test_prefix / 'share'
++test_execsdir = test_libexecdir / 'installed-tests' / 'ibus'
++test_sourcesdir = test_datadir / 'installed-tests' / 'ibus'
+ 
+ ibus_tests = [
+   { 'name': 'ibus-bus' },
+@@ -133,15 +135,15 @@
+ desktop_testing_shells = [
+   {
+     'name' : 'ibus-desktop-testing-autostart.in',
+-    'path' : get_option('libexecdir'),
++    'path' : test_libexecdir,
+   },
+   {
+     'name' : 'ibus-desktop-testing-module',
+-    'path' : get_option('libexecdir'),
++    'path' : test_libexecdir,
+   },
+   {
+     'name' : 'ibus-desktop-testing-runner.in',
+-    'path' : get_option('bindir'),
++    'path' : test_bindir,
+   },
+ ]
+ 
+@@ -151,9 +153,9 @@
+     input: _desktop_sh['name'],
+     output: '@BASENAME@',
+     configuration: {
+-      'DATADIR': get_option('prefix') / get_option('datadir'),
++      'DATADIR': test_datadir,
+       'INSTALLEDDIR': installeddir,
+-      'LIBEXECDIR': get_option('prefix') / get_option('libexecdir'),
++      'LIBEXECDIR': test_libexecdir,
+     },
+     install_dir: _desktop_sh['path'],
+     install_mode: 'rwxr-xr-x',
+@@ -206,13 +208,13 @@
+     input: 'ibus-desktop-testing.desktop.in',
+     output: 'org.freedesktop.IBus.Desktop.Testing.desktop',
+     configuration: {
+-        'libexecdir': get_option('prefix') / get_option('libexecdir'),
++        'libexecdir': test_libexecdir,
+     },
+-    install_dir: pkgdatadir / 'tests',
++    install_dir: test_datadir / 'ibus' / 'tests',
+   )
+ 
+   install_data(
+     '100-ibus-ci.rules',
+-    install_dir: pkgdatadir / 'tests',
++    install_dir: test_datadir / 'ibus' / 'tests',
+   )
+ endif
diff --git a/pkgs/by-name/ib/ibus/package.nix b/pkgs/by-name/ib/ibus/package.nix
index 0ecea6d713a3..326ae29911e5 100644
--- a/pkgs/by-name/ib/ibus/package.nix
+++ b/pkgs/by-name/ib/ibus/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
   stdenv,
-  replaceVars,
   fetchFromGitHub,
-  fetchpatch,
-  autoreconfHook,
+  meson,
+  mesonEmulatorHook,
+  ninja,
+  bashNonInteractive,
   gettext,
-  makeWrapper,
   pkg-config,
   vala,
   wrapGAppsHook3,
@@ -18,9 +18,7 @@
   gobject-introspection,
   gtk3,
   gtk4,
-  gtk-doc,
   libdbusmenu-gtk3,
-  runCommand,
   isocodes,
   cldr-annotations,
   unicode-character-database,
@@ -35,7 +33,6 @@
   wayland,
   wayland-protocols,
   wayland-scanner,
-  buildPackages,
   runtimeShell,
   nixosTests,
   versionCheckHook,
@@ -46,59 +43,35 @@
 
 let
   python3Runtime = python3.withPackages (ps: with ps; [ pygobject3 ]);
-  python3BuildEnv = python3.pythonOnBuildForHost.buildEnv.override {
-    # ImportError: No module named site
-    postBuild = ''
-      makeWrapper ${glib.dev}/bin/gdbus-codegen $out/bin/gdbus-codegen --unset PYTHONPATH
-      makeWrapper ${glib.dev}/bin/glib-genmarshal $out/bin/glib-genmarshal --unset PYTHONPATH
-      makeWrapper ${glib.dev}/bin/glib-mkenums $out/bin/glib-mkenums --unset PYTHONPATH
-    '';
-  };
-  # make-dconf-override-db.sh needs to execute dbus-launch in the sandbox,
-  # it will fail to read /etc/dbus-1/session.conf unless we add this flag
-  dbus-launch =
-    runCommand "sandbox-dbus-launch"
-      {
-        nativeBuildInputs = [ makeWrapper ];
-      }
-      ''
-        makeWrapper ${dbus}/bin/dbus-launch $out/bin/dbus-launch \
-          --add-flags --config-file=${dbus}/share/dbus-1/session.conf
-      '';
 in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ibus";
-  version = "1.5.34";
+  version = "1.5.35";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ibus";
     repo = "ibus";
     tag = finalAttrs.version;
-    hash = "sha256-MCxzMnG+g2FC4pZtDOP2c7vSRG5Zk6EfrkGnEyFvBfQ=";
+    hash = "sha256-Wd4z3NMwh9kEu18aLbdF4vGg2gOqBJbpURbinFq6fnM=";
   };
 
   patches = [
-    (replaceVars ./fix-paths.patch {
-      pythonInterpreter = python3Runtime.interpreter;
-      pythonSitePackages = python3.sitePackages;
-      # patch context
-      prefix = null;
-      datarootdir = null;
-      localedir = null;
-      # removed line only
-      PYTHON = null;
-    })
+    # Nix-specific sandbox workaround: generating schema defaults does not need
+    # a session bus, so avoid the unnecessary dbus-launch invocation.
     ./build-without-dbus-launch.patch
 
-    # Fix crashes in `gtk_im_multicontext_set_delegate` with latest GTK
-    # GTK issue: https://gitlab.gnome.org/GNOME/gtk/-/work_items/8341
-    # Upstream PR: https://github.com/ibus/ibus/pull/2929
-    (fetchpatch {
-      name = "fix-gtk-crashes.patch";
-      url = "https://github.com/ibus/ibus/commit/c534999a9dbea2666864250d74e058ecfb46e76f.patch";
-      hash = "sha256-1h48hvdrDh2Qh4+SufL147CxlfiwvP/Jv509X0WnbrA=";
-    })
+    # Fix configuration summaries when optional bindings are unavailable.
+    # https://github.com/ibus/ibus/pull/2989
+    ./initialize-optional-dependency-variables.patch
+
+    # Recognize libX11's Nix-store compose files as system compose files.
+    ./system-compose-path.patch
+
+    # Make the test prefix configurable for Nix's separate installedTests output,
+    # keeping test files and their embedded paths out of the runtime output.
+    ./installed-tests-paths.patch
   ];
 
   outputs = [
@@ -111,71 +84,72 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     # Maintainer does not want to create separate tarballs for final release candidate and release versions,
-    # so we need to set `ibus_released` to `1` in `configure.ac`. Otherwise, anyone running `ibus version` gets
+    # so we need to set `IBUS_RELEASED` to `1` in `meson.config`. Otherwise, anyone running `ibus version` gets
     # a version with an inaccurate `-rcX` suffix.
     # https://github.com/ibus/ibus/issues/2584
-    substituteInPlace configure.ac --replace "m4_define([ibus_released], [0])" "m4_define([ibus_released], [1])"
-
-    patchShebangs --build data/dconf/make-dconf-override-db.sh
-    cp ${buildPackages.gtk-doc}/share/gtk-doc/data/gtk-doc.make .
-    substituteInPlace bus/services/org.freedesktop.IBus.session.GNOME.service.in --replace "ExecStart=sh" "ExecStart=${runtimeShell}"
-    substituteInPlace bus/services/org.freedesktop.IBus.session.generic.service.in --replace "ExecStart=sh" "ExecStart=${runtimeShell}"
+    substituteInPlace meson.config --replace-fail "IBUS_RELEASED=0" "IBUS_RELEASED=1"
+
+    # Use Python with PyGObject at runtime, independently of the build Python.
+    substituteInPlace setup/ibus-setup.in \
+      --replace-fail 'exec ''${PYTHON:-@PYTHON@}' 'exec ${python3Runtime.interpreter}'
+
+    patchShebangs --build data/dconf/make-dconf-override-db.sh src/get_system_langs.py
+    # xkb-latin-layouts needs echo and glib's gsettings command to enumerate layouts.
+    substituteInPlace src/tests/xkb-latin-layouts \
+      --replace-fail '/usr/bin/echo' 'echo' \
+      --replace-fail 'gsettings get' '${lib.getExe' glib "gsettings"} get'
+    substituteInPlace \
+      bus/services/org.freedesktop.IBus.session.GNOME.service.in \
+      bus/services/org.freedesktop.IBus.session.generic.service.in \
+      --replace-fail "ExecStart=sh" "ExecStart=${runtimeShell}"
+
+    # These manual AppIndicator queries must use the host pkg-config, like dependency().
+    substituteInPlace meson.build \
+      --replace-fail "run_command('pkg-config'," "run_command('${stdenv.cc.targetPrefix}pkg-config',"
   '';
 
-  preAutoreconf = "touch ChangeLog";
-
-  configureFlags = [
-    # The `AX_PROG_{CC,CXX}_FOR_BUILD` autoconf macros can pick up unwrapped GCC binaries,
-    # so we set `{CC,CXX}_FOR_BUILD` to override that behavior.
-    # https://github.com/NixOS/nixpkgs/issues/21751
-    "CC_FOR_BUILD=${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc"
-    "CXX_FOR_BUILD=${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}c++"
-    "GLIB_COMPILE_RESOURCES=${lib.getDev buildPackages.glib}/bin/glib-compile-resources"
-    "PKG_CONFIG_VAPIGEN_VAPIGEN=${lib.getBin buildPackages.vala}/bin/vapigen"
-    "--disable-memconf"
-    "--disable-gtk2"
-    "--with-python=${python3BuildEnv.interpreter}"
-    (lib.enableFeature (!libOnly && dconf != null) "dconf")
-    (lib.enableFeature (!libOnly && libnotify != null) "libnotify")
-    (lib.enableFeature withWayland "wayland")
-    (lib.enableFeature withSystemd "systemd-services")
-    (lib.enableFeature enableUI "ui")
-    (lib.enableFeature (!libOnly) "gtk3")
-    (lib.enableFeature (!libOnly) "gtk4")
-    (lib.enableFeature (!libOnly) "xim")
-    (lib.enableFeature (!libOnly) "appindicator")
-    (lib.enableFeature (!libOnly) "tests")
-    (lib.enableFeature (!libOnly) "install-tests")
-    (lib.enableFeature (!libOnly) "emoji-dict")
-    (lib.enableFeature (!libOnly) "unicode-dict")
+  mesonFlags = [
+    (lib.mesonOption "localstatedir" "/var")
+    (lib.mesonBool "gtk-doc" false)
+    (lib.mesonBool "memconf" false)
+    (lib.mesonOption "x11-localedata-dir" "${libx11.out}/share/X11/locale")
+    (lib.mesonEnable "gtk2" false)
+    (lib.mesonOption "python-overrides-dir" "${placeholder "out"}/${python3.sitePackages}/gi/overrides")
+    (lib.mesonEnable "dconf" (!libOnly && dconf != null))
+    (lib.mesonBool "libnotify" (!libOnly && libnotify != null))
+    (lib.mesonEnable "wayland" withWayland)
+    (lib.mesonEnable "systemd-services" withSystemd)
+    (lib.mesonBool "ui" enableUI)
+    (lib.mesonBool "gtk3" (!libOnly))
+    (lib.mesonBool "gtk4" (!libOnly))
+    (lib.mesonEnable "xim" (!libOnly))
+    (lib.mesonBool "appindicator" (!libOnly))
+    (lib.mesonBool "tests" (!libOnly))
+    (lib.mesonBool "install-tests" (!libOnly))
+    (lib.mesonBool "emoji-dict" (!libOnly))
+    (lib.mesonBool "unicode-dict" (!libOnly))
   ]
   ++ lib.optionals (!libOnly) [
-    "--with-unicode-emoji-dir=${unicode-emoji}/share/unicode/emoji"
-    "--with-emoji-annotation-dir=${cldr-annotations}/share/unicode/cldr/common/annotations"
-    "--with-ucd-dir=${unicode-character-database}/share/unicode"
-  ];
-
-  makeFlags = lib.optionals (!libOnly) [
-    "test_execsdir=${placeholder "installedTests"}/libexec/installed-tests/ibus"
-    "test_sourcesdir=${placeholder "installedTests"}/share/installed-tests/ibus"
-  ];
-
-  depsBuildBuild = [
-    pkg-config
+    (lib.mesonOption "installed-tests-prefix" (placeholder "installedTests"))
+    (lib.mesonOption "unicode-emoji-dir" "${unicode-emoji}/share/unicode/emoji")
+    (lib.mesonOption "emoji-annotation-dir" "${cldr-annotations}/share/unicode/cldr/common/annotations")
+    (lib.mesonOption "ucd-dir" "${unicode-character-database}/share/unicode")
   ];
 
   nativeBuildInputs = [
-    autoreconfHook
-    gtk-doc
+    meson
+    ninja
     gettext
-    makeWrapper
     pkg-config
-    python3BuildEnv
-    dbus-launch
-    glib # required to satisfy AM_PATH_GLIB_2_0
+    python3
+    glib
     vala
     gobject-introspection
   ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    # Meson runs the compose, emoji, and Unicode generators built for the host.
+    mesonEmulatorHook
+  ]
   ++ lib.optionals (!libOnly) [
     wrapGAppsHook3
   ]
@@ -188,8 +162,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive
     dbus
-    dconf
     isocodes
     json-glib
     libx11
@@ -197,6 +171,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withSystemd [
     systemdLibs
   ]
+  ++ lib.optionals (!libOnly && dconf != null) [
+    dconf
+  ]
   ++ lib.optionals (!libOnly) [
     gtk3
     gtk4
@@ -204,16 +181,12 @@ stdenv.mkDerivation (finalAttrs: {
     libdbusmenu-gtk3
     libnotify
     python3.pkgs.pygobject3 # for pygobject overrides
-    vala # for share/vala/Makefile.vapigen (PKG_CONFIG_VAPIGEN_VAPIGEN)
   ]
   ++ lib.optionals withWayland [
     libxkbcommon
     wayland
     wayland-protocols
-    wayland-scanner # For cross, build uses $PKG_CONFIG to look for wayland-scanner
   ];
-
-  enableParallelBuilding = true;
   strictDeps = true;
 
   doCheck = false; # requires X11 daemon
@@ -223,18 +196,11 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgramArg = "version";
   versionCheckProgram = "${placeholder "out"}/bin/ibus";
 
-  postInstall = lib.optionalString (!libOnly) ''
-    # It has some hardcoded FHS paths and also we do not use it
-    # since we set up the environment in NixOS tests anyway.
-    moveToOutput "bin/ibus-desktop-testing-runner" "$installedTests"
+  postInstall = lib.optionalString (!libOnly && dconf != null) ''
+    glib-compile-schemas "$out/share/glib-2.0/schemas"
   '';
 
-  postFixup = lib.optionalString (!libOnly) ''
-    # set necessary environment also for tests
-    for f in $installedTests/libexec/installed-tests/ibus/*; do
-        wrapGApp $f
-    done
-  '';
+  wrapGAppsInOutputs = [ "out" ] ++ lib.optionals (!libOnly) [ "installedTests" ];
 
   passthru = {
     tests = lib.optionalAttrs (!libOnly) {
diff --git a/pkgs/by-name/ib/ibus/system-compose-path.patch b/pkgs/by-name/ib/ibus/system-compose-path.patch
new file mode 100644
index 000000000000..2f3423936c90
--- /dev/null
+++ b/pkgs/by-name/ib/ibus/system-compose-path.patch
@@ -0,0 +1,11 @@
+diff --git a/src/ibuscomposetable.c b/src/ibuscomposetable.c
+--- a/src/ibuscomposetable.c
++++ b/src/ibuscomposetable.c
+@@ -1603,6 +1603,7 @@
+     if (!g_ascii_strncasecmp (compose_file, "/usr/", 5) ||
+         !g_ascii_strncasecmp (compose_file, "/etc/", 5) ||
+         !g_ascii_strncasecmp (compose_file, "/opt/", 5) ||
++        g_str_has_prefix (compose_file, X11_LOCALEDATADIR "/") ||
+         !g_ascii_strncasecmp (compose_file, "/var/opt/", 9)) {
+         return TRUE;
+     }
