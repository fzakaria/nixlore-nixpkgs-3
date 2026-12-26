From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lazaret: init at 0.5.0-unstable-2026-12-21
Date: Sat, 26 Dec 2026 14:27:38 +0000
Message-ID: <607655.patch.ead88ff48f18@nixpkgs.nixlore.dev>
In-Reply-To: <607655@nixpkgs.nixlore.dev>
References: <607655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607655/commits/ead88ff48f18a75ae225f37c33b12d85c84bc368
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226142738.zOd8cxA0dK2TMVJr4tO0CqB5kcZoBscHZW2E8bs3WBs@z>

Assisted-by: Claude Code (claude-fable-5-2)
---
 pkgs/by-name/la/lazaret/package.nix | 107 ++++++++++++++++++++++++++++
 1 file changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/la/lazaret/package.nix

diff --git a/pkgs/by-name/la/lazaret/package.nix b/pkgs/by-name/la/lazaret/package.nix
new file mode 100644
index 000000000000..415046e7715e
--- /dev/null
+++ b/pkgs/by-name/la/lazaret/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitea,
+  pkg-config,
+  glib,
+  wrapGAppsHook4,
+  gtk4,
+  libadwaita,
+  systemdLibs,
+  sqlite,
+  dconf,
+  adwaita-icon-theme,
+  hicolor-icon-theme,
+  cacert,
+  nixosTests,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lazaret";
+  version = "0.5.0-unstable-2026-12-21";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "wvhulle";
+    repo = "lazaret";
+    rev = "f16ca1eee9fe3e191f9a207f11aec31073b09aad";
+    hash = "sha256-LRghliODX0OOnrlDKsxO5n4YCxDmCxWnryZYixqB/pg=";
+  };
+
+  cargoHash = "sha256-7CHhPxbuIgDzK0/7o/Tn3PC+p3Ofe9u0nUvb3054czA=";
+
+  cargoBuildFlags = [
+    "--package"
+    "lazaret"
+    "--package"
+    "lazaret-clamav-admin"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    glib
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    systemdLibs
+    sqlite
+    adwaita-icon-theme
+    dconf
+  ];
+
+  env.LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+
+  nativeCheckInputs = [ cacert ];
+
+  dontCargoInstall = true;
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "CARGO_TARGET_DIR=target/${stdenv.hostPlatform.rust.cargoShortTarget}"
+  ];
+
+  installTargets = [
+    "install-binary"
+    "install-data"
+    "install-clamav-admin"
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "$out/share:${
+      lib.makeSearchPath "share" [
+        adwaita-icon-theme
+        hicolor-icon-theme
+      ]
+    }")
+  '';
+
+  postFixup = ''
+    wrapGApp "$out/bin/lazaret"
+  '';
+
+  passthru = {
+    tests.nixos = nixosTests.lazaret;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "GTK desktop front-end for the ClamAV installed on the host";
+    homepage = "https://lazaret.app";
+    changelog = "https://codeberg.org/wvhulle/lazaret/src/commit/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wvhulle ];
+    mainProgram = "lazaret";
+    platforms = lib.platforms.linux;
+  };
+})
