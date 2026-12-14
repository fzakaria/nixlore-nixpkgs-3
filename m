From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] cellbroadcastd: init at 0.0.3
Date: Mon, 14 Dec 2026 21:28:56 +0000
Message-ID: <602501.patch.4997ec458a9b@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/4997ec458a9b3d89fbf1a834f3a79b1fa23f3e62
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212856.gb3kG84YDnFSEpe1RuJgkZ7s-Ern_dwch1n2ahDVHWE@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ce/cellbroadcastd/package.nix | 71 ++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/ce/cellbroadcastd/package.nix

diff --git a/pkgs/by-name/ce/cellbroadcastd/package.nix b/pkgs/by-name/ce/cellbroadcastd/package.nix
new file mode 100644
index 000000000000..787b2317f66d
--- /dev/null
+++ b/pkgs/by-name/ce/cellbroadcastd/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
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
+  directoryListingUpdater,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cellbroadcastd";
+  version = "0.0.3";
+
+  src = fetchzip {
+    url = "https://sources.phosh.mobi/releases/cellbroadcastd/cellbroadcastd-${finalAttrs.version}.tar.xz";
+    hash = "sha256-T32DXYhMwnPvMDqX0wCt0db1TxJdyQBbKqWr5Ky8xrk=";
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
+    (lib.mesonOption "systemd_user_unit_dir" "${placeholder "out"}/lib/systemd/user")
+  ];
+
+  passthru = {
+    updateScript = directoryListingUpdater {
+      pname = "cellbroadcastd";
+    };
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
