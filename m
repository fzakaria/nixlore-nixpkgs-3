From: "Greg Burd" <greg@burd.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hylki: init at 1.43.1
Date: Wed, 16 Dec 2026 20:33:50 +0000
Message-ID: <603398.patch.390925a91d6c@nixpkgs.nixlore.dev>
In-Reply-To: <603398@nixpkgs.nixlore.dev>
References: <603398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603398/commits/390925a91d6c99e6d65533208fc3506db7553837
X-GitHub-Login: gburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hylki is a GNOME-native email client written in Rust against GTK4,
libadwaita and relm4. Upstream: https://hyprlab.co/hylki/

Built from source rather than upstream's Fedora RPM or Flatpaks. It is a
plain cargo build despite the GNOME stack, with a build.rs that calls
glib_build_tools::compile_resources three times for the icon,
sender-logo and notification-sound gresource bundles -- hence glib in
nativeBuildInputs. wrapGAppsHook4 is required: a GTK4/libadwaita app
aborts at startup without GSETTINGS_SCHEMA_DIR and the GIO module path.

preCheck points XDG_DATA_DIRS at shared-mime-info because two tests
resolve attachment MIME types through the shared MIME database and
otherwise see application/octet-stream where application/pdf is
expected. With the database present the suite is clean: 665 passed, 0
failed, 20 ignored upstream.

No versionCheckHook: hylki accepts no --version/-v flag (it is a GTK
application whose only option parsing is GApplication's), so the hook
has nothing to match against.

The licence is AGPL-3.0-or-later (upstream Cargo.toml), so the meta uses
lib.licenses.agpl3Plus.

Also adds a maintainer entry for gburd.

Assisted-by: Claude Opus 4.8
---
 maintainers/maintainer-list.nix   |  6 +++
 pkgs/by-name/hy/hylki/package.nix | 88 +++++++++++++++++++++++++++++++
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/hy/hylki/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b8b8b358532f..5818b38e3653 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10544,6 +10544,12 @@
     githubId = 37017396;
     name = "gbtb";
   };
+  gburd = {
+    email = "greg@burd.me";
+    github = "gburd";
+    githubId = 6928;
+    name = "Greg Burd";
+  };
   gcleroux = {
     email = "guillaume@cleroux.dev";
     github = "gcleroux";
diff --git a/pkgs/by-name/hy/hylki/package.nix b/pkgs/by-name/hy/hylki/package.nix
new file mode 100644
index 000000000000..0450bfc960a1
--- /dev/null
+++ b/pkgs/by-name/hy/hylki/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook4,
+  dbus,
+  glib,
+  gpgme,
+  gtk4,
+  libadwaita,
+  libgpg-error,
+  libsoup_3,
+  openssl,
+  poppler,
+  shared-mime-info,
+  sqlite,
+  webkitgtk_6_0,
+  gsettings-desktop-schemas,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hylki";
+  version = "1.43.1";
+
+  src = fetchFromGitHub {
+    owner = "hyprlab";
+    repo = "hylki";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-E+jNQ651OPuvWqX8SBmd88IZmNi6m0FHHQGRYQO0swI=";
+  };
+
+  cargoHash = "sha256-MPi5hPsbi4qvxwlMCxPqgu0tBYXxuxMxCmSE8esakak=";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+    # build.rs calls glib_build_tools::compile_resources for the icon,
+    # sender-logo and notification-sound gresource bundles.
+    glib
+    shared-mime-info
+  ];
+
+  buildInputs = [
+    dbus
+    glib
+    gpgme
+    gtk4
+    gsettings-desktop-schemas
+    libadwaita
+    libgpg-error
+    libsoup_3
+    openssl
+    poppler
+    sqlite
+    webkitgtk_6_0
+  ];
+
+  # Two tests resolve attachment MIME types through the shared MIME database
+  # and get application/octet-stream instead of application/pdf without it.
+  preCheck = ''
+    export XDG_DATA_DIRS="${shared-mime-info}/share"
+  '';
+
+  postInstall = ''
+    for d in data/*.desktop; do
+      [ -e "$d" ] || continue
+      install -Dm444 "$d" "$out/share/applications/$(basename "$d")"
+    done
+    for g in data/*.gschema.xml; do
+      [ -e "$g" ] || continue
+      install -Dm444 "$g" "$out/share/glib-2.0/schemas/$(basename "$g")"
+    done
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GNOME-native email client built with Rust and libadwaita";
+    homepage = "https://hyprlab.co/hylki/";
+    changelog = "https://github.com/hyprlab/hylki/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "hylki";
+    maintainers = with lib.maintainers; [ gburd ];
+    platforms = lib.platforms.linux;
+  };
+})
