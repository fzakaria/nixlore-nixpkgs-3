From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] phosh-session-services: init at 0.3.0
Date: Mon, 14 Dec 2026 21:28:52 +0000
Message-ID: <602501.patch.8d2ccdeec577@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/8d2ccdeec577e2c336c57421915e04c4acc80421
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212852.SnsqsKtD2BAQ2Sa8W7WGFzh0wChWuLnsq0BQCkU53Fs@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../ph/phosh-session-services/package.nix     | 89 +++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/ph/phosh-session-services/package.nix

diff --git a/pkgs/by-name/ph/phosh-session-services/package.nix b/pkgs/by-name/ph/phosh-session-services/package.nix
new file mode 100644
index 000000000000..891a4ac9c8a5
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-session-services/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  rustPlatform,
+  aws-lc,
+  cargo,
+  common-updater-scripts,
+  desktop-file-utils,
+  directoryListingUpdater,
+  _experimental-update-script-combinators,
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
+    (lib.mesonOption "systemd_user_unit_dir" "${placeholder "out"}/lib/systemd/user")
+  ];
+
+  passthru = {
+    updateScript = _experimental-update-script-combinators.sequence [
+      (directoryListingUpdater {
+        pname = "phosh-session-services";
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
+            update-source-version phosh-session-services \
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
+    description = "Various Rust based services for Phosh's session";
+    homepage = "https://gitlab.gnome.org/World/Phosh/phosh-session-services";
+    changelog = "https://gitlab.gnome.org/World/Phosh/phosh-session-services/-/releases/v${finalAttrs.version}";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+  };
+})
