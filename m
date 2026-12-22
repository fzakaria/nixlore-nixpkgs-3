From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flatseal: init at 2.4.1
Date: Tue, 22 Dec 2026 09:26:28 +0000
Message-ID: <605931.patch.4430430a86a1@nixpkgs.nixlore.dev>
In-Reply-To: <605931@nixpkgs.nixlore.dev>
References: <605931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605931/commits/4430430a86a1bec5e873c9d29b27fe2e7e82e81a
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fl/flatseal/fix-entry-point-name.patch    |  8 ++
 pkgs/by-name/fl/flatseal/package.nix          | 91 +++++++++++++++++++
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/fl/flatseal/fix-entry-point-name.patch
 create mode 100644 pkgs/by-name/fl/flatseal/package.nix

diff --git a/pkgs/by-name/fl/flatseal/fix-entry-point-name.patch b/pkgs/by-name/fl/flatseal/fix-entry-point-name.patch
new file mode 100644
index 000000000000..3e9d36445fd0
--- /dev/null
+++ b/pkgs/by-name/fl/flatseal/fix-entry-point-name.patch
@@ -0,0 +1,8 @@
+--- a/src/com.github.tchx84.Flatseal.in
++++ b/src/com.github.tchx84.Flatseal.in
+@@ -1,4 +1,5 @@
+ #!@GJS@
++imports.package._findEffectiveEntryPointName = () => 'com.github.tchx84.Flatseal';
+ imports.package.init({
+   name: "@PACKAGE_NAME@",
+   version: "@PACKAGE_VERSION@",
diff --git a/pkgs/by-name/fl/flatseal/package.nix b/pkgs/by-name/fl/flatseal/package.nix
new file mode 100644
index 000000000000..16aac76b68cf
--- /dev/null
+++ b/pkgs/by-name/fl/flatseal/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  appstream,
+  dbus,
+  desktop-file-utils,
+  fetchFromGitHub,
+  gjs,
+  glib,
+  gobject-introspection,
+  jasmine-gjs,
+  libadwaita,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  webkitgtk_6_0,
+  wrapGAppsHook4,
+  xvfb-run,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flatseal";
+  version = "2.4.1";
+
+  src = fetchFromGitHub {
+    owner = "tchx84";
+    repo = "Flatseal";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0+9gHZ23UyDH+f+Ii02QoxSe/CvQ8uY+D9mScYBT8oQ=";
+  };
+
+  patches = [
+    # gjs derives the gresource file names from the invocation name, which
+    # wrapGAppsHook4 changes to `.com.github.tchx84.Flatseal-wrapped`.
+    ./fix-entry-point-name.patch
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    desktop-file-utils # for `desktop-file-validate` and `update-desktop-database`
+    gjs
+    glib # for `glib-compile-resources` and `glib-compile-schemas`
+    gobject-introspection # for setup hook populating GI_TYPELIB_PATH
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    appstream
+    gjs
+    libadwaita
+    webkitgtk_6_0
+  ];
+
+  nativeCheckInputs = [
+    appstream # for `appstreamcli`
+    dbus
+    jasmine-gjs
+    xvfb-run
+  ];
+
+  doCheck = true;
+
+  # Xvfb provides the display that GTK needs for the widget tests in the
+  # Jasmine suite.
+  #
+  # dbus-run-session provides the session bus for its mock permission store.
+  #
+  # `-d` lets each Xvfb pick a free display, which `-a` does not do reliably
+  # when meson starts tests in parallel.
+  mesonCheckFlags = [
+    "--wrapper=xvfb-run -d dbus-run-session --config-file=${dbus}/share/dbus-1/session.conf"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Graphical utility to review and modify permissions of Flatpak applications";
+    homepage = "https://github.com/tchx84/Flatseal";
+    changelog = "https://github.com/tchx84/Flatseal/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "com.github.tchx84.Flatseal";
+    maintainers = with lib.maintainers; [ ilkecan ];
+    platforms = lib.platforms.linux;
+  };
+})
