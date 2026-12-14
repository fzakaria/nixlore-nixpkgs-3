From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] phosh-file-selector: init at 0.2.1
Date: Mon, 14 Dec 2026 21:28:58 +0000
Message-ID: <602501.patch.f337e23d7c53@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/f337e23d7c53e7fdf59b717b5150ab358221e1aa
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212858.iFDPXv9SRNf67X3M-Q0bqMkxpoCSWk5oNG8g7ZJbnvQ@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../ph/phosh-file-selector/package.nix        | 75 +++++++++++++++++++
 pkgs/by-name/ph/phosh-file-selector/update.sh |  7 ++
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/ph/phosh-file-selector/package.nix
 create mode 100644 pkgs/by-name/ph/phosh-file-selector/update.sh

diff --git a/pkgs/by-name/ph/phosh-file-selector/package.nix b/pkgs/by-name/ph/phosh-file-selector/package.nix
new file mode 100644
index 000000000000..5a03c05172bf
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-file-selector/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  rustPlatform,
+  cargo,
+  desktop-file-utils,
+  gettext,
+  glib,
+  gtk4,
+  libadwaita,
+  meson,
+  ninja,
+  pkg-config,
+  rustc,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "phosh-file-selector";
+  version = "0.2.1";
+
+  src = fetchurl {
+    url = "https://sources.phosh.mobi/releases/PhoshFileSelector/PhoshFileSelector-${finalAttrs.version}.tar.xz";
+    hash = "sha256-uSlBVZUdhXjmy7e7DTgwwhRPMQbShsQr18Mev+RJ0a0=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-ISDPLdElUxKC6hwaODX/NpX6SbYLKpNAWn2WX5BZpJ4=";
+  };
+
+  strictDeps = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cargo
+    desktop-file-utils
+    gettext
+    glib
+    gtk4
+    meson
+    ninja
+    pkg-config
+    rustc
+    rustPlatform.cargoSetupHook
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+  ];
+
+  mesonFlags = [
+    (lib.mesonOption "systemd_user_unit_dir" "${placeholder "out"}/lib/systemd/user")
+    (lib.mesonBool "shared-lib" true)
+    (lib.mesonBool "examples" false)
+  ];
+
+  passthru = {
+    updateScript = ./update.sh;
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "File chooser widget for Phosh";
+    homepage = "https://gitlab.gnome.org/World/Phosh/pfs";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "pfs-open";
+  };
+})
diff --git a/pkgs/by-name/ph/phosh-file-selector/update.sh b/pkgs/by-name/ph/phosh-file-selector/update.sh
new file mode 100644
index 000000000000..f0b8227f837b
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-file-selector/update.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts git nix-update
+set -euo pipefail
+latest_tag=$(list-git-tags --url="https://gitlab.gnome.org/World/Phosh/pfs.git" | sort -V | tail -n1)
+latest_tag=${latest_tag##v}
+cd "$(git rev-parse --show-toplevel)"
+nix-update --version "$latest_tag" phosh-file-selector
