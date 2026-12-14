From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] phosh-session-services: init at 0.3.0
Date: Mon, 14 Dec 2026 21:28:52 +0000
Message-ID: <602501.patch.c60c47df6810@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/c60c47df6810d511dcd6d288d9d069eaae8da118
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212852.Hsw8dBRsYAf4JkPC3xy2VzprMNPkwBLNN8t4yBCNjVI@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../ph/phosh-session-services/package.nix     | 65 +++++++++++++++++++
 .../ph/phosh-session-services/update.sh       |  7 ++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ph/phosh-session-services/package.nix
 create mode 100755 pkgs/by-name/ph/phosh-session-services/update.sh

diff --git a/pkgs/by-name/ph/phosh-session-services/package.nix b/pkgs/by-name/ph/phosh-session-services/package.nix
new file mode 100644
index 000000000000..b9b88da0f3e3
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-session-services/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  rustPlatform,
+  aws-lc,
+  cargo,
+  desktop-file-utils,
+  gettext,
+  gtk4,
+  meson,
+  ninja,
+  pkg-config,
+  rustc,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "phosh-session-services";
+  version = "0.3.0";
+
+  src = fetchurl {
+    url = "https://sources.phosh.mobi/releases/phosh-session-services/phosh-session-services-${finalAttrs.version}.tar.xz";
+    hash = "sha256-lgJrN40ojeFsJDKY7p7bGzBoBpRQZjpEEy+AewNTeq0=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-fpLSZFRIN3Ch2JojcR1XBBBmR4M6eylS0rAlUCvmVPw=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cargo
+    desktop-file-utils
+    gettext
+    gtk4
+    meson
+    ninja
+    pkg-config
+    rustc
+    rustPlatform.cargoSetupHook
+  ];
+
+  buildInputs = [
+    aws-lc
+  ];
+
+  mesonFlags = [
+    (lib.mesonOption "systemd_user_unit_dir" "${placeholder "out"}/share/systemd/user")
+  ];
+
+  passthru = {
+    updateScript = ./update.sh;
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Various Rust based services for Phosh's session";
+    homepage = "https://gitlab.gnome.org/World/Phosh/phosh-session-services";
+    changelog = "https://gitlab.gnome.org/World/Phosh/phosh-session-services/-/releases/v${finalAttrs.version}";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+  };
+})
diff --git a/pkgs/by-name/ph/phosh-session-services/update.sh b/pkgs/by-name/ph/phosh-session-services/update.sh
new file mode 100755
index 000000000000..dd448ea4da55
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-session-services/update.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts git nix-update
+set -euo pipefail
+latest_tag=$(list-git-tags --url="https://gitlab.gnome.org/World/Phosh/phosh-session-services.git" | sort -V | tail -n1)
+latest_tag=${latest_tag##v}
+cd "$(git rev-parse --show-toplevel)"
+nix-update --version "$latest_tag" phosh-session-services
