From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] phosh-file-selector: init at 0.2.1
Date: Mon, 14 Dec 2026 21:28:58 +0000
Message-ID: <602501.patch.c8946defba87@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/c8946defba8732a2199ebd506ca4c5b52f21b4ad
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212858.kMct8qOPkwKBW-di9J6PIj3wXfPTqN5Pm5xbGSH9Ra8@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../ph/phosh-file-selector/package.nix        | 98 +++++++++++++++++++
 1 file changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/ph/phosh-file-selector/package.nix

diff --git a/pkgs/by-name/ph/phosh-file-selector/package.nix b/pkgs/by-name/ph/phosh-file-selector/package.nix
new file mode 100644
index 000000000000..5821b55eb371
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-file-selector/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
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
+  directoryListingUpdater,
+  _experimental-update-script-combinators,
+  common-updater-scripts,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "phosh-file-selector";
+  version = "0.2.1";
+
+  src = fetchzip {
+    url = "https://sources.phosh.mobi/releases/PhoshFileSelector/PhoshFileSelector-${finalAttrs.version}.tar.xz";
+    hash = "sha256-d1c/MEL+uwL0PRurtVS/8hlo7a4eqcFYwekGPJU74Lc=";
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
+    updateScript = _experimental-update-script-combinators.sequence [
+      (directoryListingUpdater {
+        pname = "PhoshFileSelector";
+      })
+      {
+        command = [
+          "sh"
+          "-c"
+          ''
+            PATH=${
+              lib.makeBinPath [
+                common-updater-scripts
+              ]
+            }
+            update-source-version phosh-file-selector \
+              --ignore-same-version \
+              --source-key=cargoDeps.vendorStaging > /dev/null
+          ''
+        ];
+        supportedFeatures = [ "silent" ];
+      }
+    ];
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
