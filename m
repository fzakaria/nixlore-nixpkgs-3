From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] gramps: use toPythonApplication
Date: Thu, 24 Sep 2026 10:48:19 +0000
Message-ID: <566475.patch.e2f6033ec594@nixpkgs.nixlore.dev>
In-Reply-To: <566475@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475/commits/e2f6033ec5945b990000cb2cc0ee35cee835c82b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../check-locale-hasattr-textdomain.patch     |  19 ---
 .../gramps/disable-gtk-warning-dialog.patch   |  13 --
 pkgs/by-name/gr/gramps/package.nix            | 124 +--------------
 .../check-locale-hasattr-textdomain.patch     |  19 +++
 .../python-modules/gramps/default.nix         | 144 ++++++++++++++++++
 .../gramps/disable-gtk-warning-dialog.patch   |  13 ++
 pkgs/top-level/python-packages.nix            |   2 +
 7 files changed, 183 insertions(+), 151 deletions(-)
 delete mode 100644 pkgs/by-name/gr/gramps/check-locale-hasattr-textdomain.patch
 delete mode 100644 pkgs/by-name/gr/gramps/disable-gtk-warning-dialog.patch
 create mode 100644 pkgs/development/python-modules/gramps/check-locale-hasattr-textdomain.patch
 create mode 100644 pkgs/development/python-modules/gramps/default.nix
 create mode 100644 pkgs/development/python-modules/gramps/disable-gtk-warning-dialog.patch

diff --git a/pkgs/by-name/gr/gramps/check-locale-hasattr-textdomain.patch b/pkgs/by-name/gr/gramps/check-locale-hasattr-textdomain.patch
deleted file mode 100644
index e1573ba5de33..000000000000
--- a/pkgs/by-name/gr/gramps/check-locale-hasattr-textdomain.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/gramps/gen/utils/grampslocale.py b/gramps/gen/utils/grampslocale.py
-index f25030e..59c1c90 100644
---- a/gramps/gen/utils/grampslocale.py
-+++ b/gramps/gen/utils/grampslocale.py
-@@ -370,8 +370,12 @@ class GrampsLocale:
-                 )
-             else:
-                 # bug12278, _build_popup_ui() under linux and macOS
--                locale.textdomain(self.localedomain)
--                locale.bindtextdomain(self.localedomain, self.localedir)
-+                if hasattr(locale, 'textdomain'):
-+                    locale.textdomain(self.localedomain)
-+                    locale.bindtextdomain(self.localedomain, self.localedir)
-+                else:
-+                    gettext.textdomain(self.localedomain)
-+                    gettext.bindtextdomain(self.localedomain, self.localedir)
- 
-         self.rtl_locale = False
-         if self.language[0] in _RTL_LOCALES:
diff --git a/pkgs/by-name/gr/gramps/disable-gtk-warning-dialog.patch b/pkgs/by-name/gr/gramps/disable-gtk-warning-dialog.patch
deleted file mode 100644
index 5d07253de264..000000000000
--- a/pkgs/by-name/gr/gramps/disable-gtk-warning-dialog.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/gramps/gui/grampsgui.py b/gramps/gui/grampsgui.py
-index 26ef1a2..217e2a6 100644
---- a/gramps/gui/grampsgui.py
-+++ b/gramps/gui/grampsgui.py
-@@ -575,7 +575,7 @@ class Gramps:
- 
-         if (
-             lin()
--            and "SNAP" not in os.environ
-+            and False
-             and glocale.lang != "C"
-             and not gettext.find(GTK_GETTEXT_DOMAIN)
-         ):
diff --git a/pkgs/by-name/gr/gramps/package.nix b/pkgs/by-name/gr/gramps/package.nix
index 4b9e6177b868..44075dc3b1c6 100644
--- a/pkgs/by-name/gr/gramps/package.nix
+++ b/pkgs/by-name/gr/gramps/package.nix
@@ -1,126 +1,12 @@
 {
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  gtk3,
   python3Packages,
-  glibcLocales,
-  intltool,
-  gexiv2_0_10,
-  pango,
-  gobject-introspection,
-  wrapGAppsHook3,
-  gettext,
-  desktopToDarwinBundle,
-  # Optional packages:
   enableOSM ? true,
-  osm-gps-map,
-  glib-networking,
   enableGraphviz ? true,
-  graphviz,
   enableGhostscript ? true,
-  ghostscript,
 }:
 
-python3Packages.buildPythonApplication (finalAttrs: {
-  version = "6.0.8";
-  pname = "gramps";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "gramps-project";
-    repo = "gramps";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Kq+QyhghBmUzl+ooCYSl2yNMvrBDnQS6Zg3nBI1jbRo=";
-  };
-
-  patches = [
-    # textdomain doesn't exist as a property on locale when running on Darwin
-    ./check-locale-hasattr-textdomain.patch
-    # disables the startup warning about bad GTK installation
-    ./disable-gtk-warning-dialog.patch
-  ];
-
-  build-system = [
-    python3Packages.setuptools
-  ];
-
-  dependencies = with python3Packages; [
-    berkeleydb
-    orjson
-    pyicu
-    pygobject3
-    pycairo
-  ];
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    intltool
-    gettext
-    gobject-introspection
-  ];
-
-  nativeCheckInputs = [
-    glibcLocales
-    python3Packages.unittestCheckHook
-    python3Packages.jsonschema
-    python3Packages.mock
-    python3Packages.lxml
-  ]
-  # TODO: use JHBuild to build the Gramps' bundle
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    desktopToDarwinBundle
-  ];
-
-  buildInputs = [
-    gtk3
-    pango
-    gexiv2_0_10
-  ]
-  # Map support
-  ++ lib.optionals enableOSM [
-    osm-gps-map
-    glib-networking
-  ]
-  # Graphviz support
-  ++ lib.optional enableGraphviz graphviz
-  # Ghostscript support
-  ++ lib.optional enableGhostscript ghostscript;
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-    mkdir .git # Make gramps think that it's not in an installed state
-  '';
-
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=(
-      "''${gappsWrapperArgs[@]}"
-    )
-  '';
-
-  # https://github.com/NixOS/nixpkgs/issues/149812
-  # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection
-  strictDeps = false;
-
-  meta = {
-    description = "Genealogy software";
-    mainProgram = "gramps";
-    homepage = "https://gramps-project.org";
-    maintainers = with lib.maintainers; [
-      jk
-      pinpox
-      tomasajt
-    ];
-    changelog = "https://github.com/gramps-project/gramps/blob/${finalAttrs.src.rev}/ChangeLog";
-    longDescription = ''
-      Every person has their own story but they are also part of a collective
-      family history. Gramps gives you the ability to record the many details of
-      an individual's life as well as the complex relationships between various
-      people, places and events. All of your research is kept organized,
-      searchable and as precise as you need it to be.
-    '';
-    license = lib.licenses.gpl2Plus;
-  };
-})
+python3Packages.toPythonApplication (
+  python3Packages.gramps.override {
+    inherit enableOSM enableGraphviz enableGhostscript;
+  }
+)
diff --git a/pkgs/development/python-modules/gramps/check-locale-hasattr-textdomain.patch b/pkgs/development/python-modules/gramps/check-locale-hasattr-textdomain.patch
new file mode 100644
index 000000000000..e1573ba5de33
--- /dev/null
+++ b/pkgs/development/python-modules/gramps/check-locale-hasattr-textdomain.patch
@@ -0,0 +1,19 @@
+diff --git a/gramps/gen/utils/grampslocale.py b/gramps/gen/utils/grampslocale.py
+index f25030e..59c1c90 100644
+--- a/gramps/gen/utils/grampslocale.py
++++ b/gramps/gen/utils/grampslocale.py
+@@ -370,8 +370,12 @@ class GrampsLocale:
+                 )
+             else:
+                 # bug12278, _build_popup_ui() under linux and macOS
+-                locale.textdomain(self.localedomain)
+-                locale.bindtextdomain(self.localedomain, self.localedir)
++                if hasattr(locale, 'textdomain'):
++                    locale.textdomain(self.localedomain)
++                    locale.bindtextdomain(self.localedomain, self.localedir)
++                else:
++                    gettext.textdomain(self.localedomain)
++                    gettext.bindtextdomain(self.localedomain, self.localedir)
+ 
+         self.rtl_locale = False
+         if self.language[0] in _RTL_LOCALES:
diff --git a/pkgs/development/python-modules/gramps/default.nix b/pkgs/development/python-modules/gramps/default.nix
new file mode 100644
index 000000000000..01e5e1843951
--- /dev/null
+++ b/pkgs/development/python-modules/gramps/default.nix
@@ -0,0 +1,144 @@
+{
+  stdenv,
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  desktopToDarwinBundle,
+  gettext,
+  gobject-introspection,
+  intltool,
+  wrapGAppsHook3,
+
+  # buildInputs
+  gexiv2_0_10,
+  gtk3,
+  pango,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  berkeleydb,
+  orjson,
+  pycairo,
+  pygobject3,
+  pyicu,
+
+  # nativeCheckInputs
+  glibcLocales,
+  jsonschema,
+  lxml,
+  mock,
+  unittestCheckHook,
+  writableTmpDirAsHomeHook,
+
+  # Optional packages:
+  enableOSM ? true,
+  glib-networking,
+  osm-gps-map,
+  enableGraphviz ? true,
+  graphviz,
+  enableGhostscript ? true,
+  ghostscript,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "gramps";
+  version = "6.0.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gramps-project";
+    repo = "gramps";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Kq+QyhghBmUzl+ooCYSl2yNMvrBDnQS6Zg3nBI1jbRo=";
+  };
+
+  patches = [
+    # textdomain doesn't exist as a property on locale when running on Darwin
+    ./check-locale-hasattr-textdomain.patch
+    # disables the startup warning about bad GTK installation
+    ./disable-gtk-warning-dialog.patch
+  ];
+
+  nativeBuildInputs = [
+    gettext
+    gobject-introspection
+    intltool
+    wrapGAppsHook3
+  ]
+  # TODO: use JHBuild to build the Gramps' bundle
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
+  ];
+
+  buildInputs = [
+    gexiv2_0_10
+    gtk3
+    pango
+  ]
+  # Map support
+  ++ lib.optionals enableOSM [
+    glib-networking
+    osm-gps-map
+  ]
+  # Graphviz support
+  ++ lib.optional enableGraphviz graphviz
+  # Ghostscript support
+  ++ lib.optional enableGhostscript ghostscript;
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    berkeleydb
+    orjson
+    pycairo
+    pygobject3
+    pyicu
+  ];
+
+  nativeCheckInputs = [
+    glibcLocales
+    jsonschema
+    lxml
+    mock
+    unittestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}"
+    )
+  '';
+
+  # https://github.com/NixOS/nixpkgs/issues/149812
+  # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection
+  strictDeps = false;
+
+  meta = {
+    description = "Genealogy software";
+    mainProgram = "gramps";
+    homepage = "https://gramps-project.org";
+    maintainers = with lib.maintainers; [
+      jk
+      pinpox
+      tomasajt
+    ];
+    changelog = "https://github.com/gramps-project/gramps/blob/${finalAttrs.src.rev}/ChangeLog";
+    longDescription = ''
+      Every person has their own story but they are also part of a collective
+      family history. Gramps gives you the ability to record the many details of
+      an individual's life as well as the complex relationships between various
+      people, places and events. All of your research is kept organized,
+      searchable and as precise as you need it to be.
+    '';
+    license = lib.licenses.gpl2Plus;
+  };
+})
diff --git a/pkgs/development/python-modules/gramps/disable-gtk-warning-dialog.patch b/pkgs/development/python-modules/gramps/disable-gtk-warning-dialog.patch
new file mode 100644
index 000000000000..5d07253de264
--- /dev/null
+++ b/pkgs/development/python-modules/gramps/disable-gtk-warning-dialog.patch
@@ -0,0 +1,13 @@
+diff --git a/gramps/gui/grampsgui.py b/gramps/gui/grampsgui.py
+index 26ef1a2..217e2a6 100644
+--- a/gramps/gui/grampsgui.py
++++ b/gramps/gui/grampsgui.py
+@@ -575,7 +575,7 @@ class Gramps:
+ 
+         if (
+             lin()
+-            and "SNAP" not in os.environ
++            and False
+             and glocale.lang != "C"
+             and not gettext.find(GTK_GETTEXT_DOMAIN)
+         ):
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02eb2203c948..4a58a4578c12 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7432,6 +7432,8 @@ self: super: with self; {
 
   grammalecte = callPackage ../development/python-modules/grammalecte { };
 
+  gramps = callPackage ../development/python-modules/gramps { };
+
   grandalf = callPackage ../development/python-modules/grandalf { };
 
   grandstream-home-api = callPackage ../development/python-modules/grandstream-home-api { };
