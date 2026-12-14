From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] cellbroadcastd: init at 0.0.3
Date: Mon, 14 Dec 2026 21:28:56 +0000
Message-ID: <602501.patch.bc7d5bece969@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/bc7d5bece96908b76b1f69609152056c8fe697b4
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212856.psMY-XfRm3cV4lEFp4p2217RmjW76zFEd7ekbyNL3gU@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ce/cellbroadcastd/package.nix | 68 ++++++++++++++++++++++
 pkgs/by-name/ce/cellbroadcastd/update.sh   |  7 +++
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/ce/cellbroadcastd/package.nix
 create mode 100755 pkgs/by-name/ce/cellbroadcastd/update.sh

diff --git a/pkgs/by-name/ce/cellbroadcastd/package.nix b/pkgs/by-name/ce/cellbroadcastd/package.nix
new file mode 100644
index 000000000000..7c2719938b4a
--- /dev/null
+++ b/pkgs/by-name/ce/cellbroadcastd/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  glib,
+  pkg-config,
+  gmobile,
+  mobile-broadband-provider-info,
+  modemmanager,
+  gettext,
+  gobject-introspection,
+  vala,
+  ninja,
+  wrapGAppsHook4,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cellbroadcastd";
+  version = "0.0.3";
+
+  src = fetchurl {
+    url = "https://sources.phosh.mobi/releases/cellbroadcastd/cellbroadcastd-${finalAttrs.version}.tar.xz";
+    hash = "sha256-aG1EzQLiPvqt4NKOo/NNllYthW22d2/Qr028D+OjA5I=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gettext
+    glib
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib
+    gmobile
+    mobile-broadband-provider-info
+    modemmanager
+    gobject-introspection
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
+    description = "Receive, notify about and keep a history of cell broadcast messages";
+    homepage = "https://gitlab.freedesktop.org/devrtz/cellbroadcastd";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "cellbroadcastd";
+  };
+})
diff --git a/pkgs/by-name/ce/cellbroadcastd/update.sh b/pkgs/by-name/ce/cellbroadcastd/update.sh
new file mode 100755
index 000000000000..d4187bf71e00
--- /dev/null
+++ b/pkgs/by-name/ce/cellbroadcastd/update.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts git nix-update
+set -euo pipefail
+latest_tag=$(list-git-tags --url="https://gitlab.freedesktop.org/devrtz/cellbroadcastd.git" | sort -V | tail -n1)
+latest_tag=${latest_tag##v}
+cd "$(git rev-parse --show-toplevel)"
+nix-update --version "$latest_tag" cellbroadcastd
