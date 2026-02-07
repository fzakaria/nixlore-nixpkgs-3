From: "Petr Hodina" <petr.hodina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picplanner: init at 0.5.4
Date: Sat, 07 Feb 2026 18:36:00 +0000
Message-ID: <488058.patch.5521abebfa50@nixpkgs.nixlore.dev>
In-Reply-To: <488058@nixpkgs.nixlore.dev>
References: <488058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488058/commits/5521abebfa50976c4ebc3e2afa5c9df0ea2ea03e
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 pkgs/by-name/pi/picplanner/package.nix | 72 ++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/pi/picplanner/package.nix

diff --git a/pkgs/by-name/pi/picplanner/package.nix b/pkgs/by-name/pi/picplanner/package.nix
new file mode 100644
index 000000000000..21a71ba6c468
--- /dev/null
+++ b/pkgs/by-name/pi/picplanner/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  gettext,
+  glib,
+  gtk4,
+  libadwaita,
+  libshumate,
+  geocode-glib_2,
+  libgweather,
+  geoclue2,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "picplanner";
+  version = "0.5.4";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "Zwarf";
+    repo = "picplanner";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pDsm/IZQuXLAOOWDyL6lJ/W4uE7bX6YtfW1do4ELpBA=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    desktop-file-utils
+    gettext
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    libshumate
+    geocode-glib_2
+    libgweather
+    geoclue2
+    glib
+  ];
+
+  postPatch = ''
+    # Install script tries to run host tools not allowed in Nix builds
+    sed -i "/meson.add_install_script/d" meson.build
+  '';
+
+  preFixup = ''
+    # Not handled automatically by wrapGAppsHook4
+    glib-compile-schemas "$out/share/gsettings-schemas/$name/glib-2.0/schemas"
+  '';
+
+  strictDeps = true;
+
+  meta = {
+    description = "Application for photographers to plan the position of the Sun, Moon and Milky Way";
+    homepage = "https://gitlab.com/Zwarf/picplanner";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ phodina ];
+    platforms = lib.platforms.linux;
+    mainProgram = "picplanner";
+  };
+})
