From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] phosh-wifi-qr-connect: init at 0-unstable-2026-12-02
Date: Mon, 14 Dec 2026 21:28:57 +0000
Message-ID: <602501.patch.2b9784f6a86f@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/2b9784f6a86f1ca0ee8410c46c30a32783d03b08
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212857.Nqv-Yw3Jx0NJm-5vPFZmwQvyegFno158PMuMXKTklgI@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../ph/phosh-wifi-qr-connect/package.nix      | 77 +++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/ph/phosh-wifi-qr-connect/package.nix

diff --git a/pkgs/by-name/ph/phosh-wifi-qr-connect/package.nix b/pkgs/by-name/ph/phosh-wifi-qr-connect/package.nix
new file mode 100644
index 000000000000..0279947d4473
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-wifi-qr-connect/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  rustPlatform,
+  cairo,
+  cargo,
+  desktop-file-utils,
+  gdk-pixbuf,
+  gettext,
+  glib,
+  graphene,
+  gtk4,
+  libadwaita,
+  meson,
+  ninja,
+  pango,
+  pkg-config,
+  rustc,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "phosh-wifi-qr-connect";
+  version = "0-unstable-2026-12-02";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    group = "World";
+    owner = "Phosh";
+    repo = "phosh-wifi-qr-connect";
+    rev = "117927c92a57c932c20b37757dd35409d1763136";
+    hash = "sha256-0RIAm3S2y7X8W3KRGVJU4U5mw4Ni4fvQ1X5gCZcEY58=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-BHzECHtk5kWy/YoWvDMrhUR/CWkpkGlhyyY7+qjPbBE=";
+  };
+
+  strictDeps = true;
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
+    cairo
+    gdk-pixbuf
+    glib
+    graphene
+    gtk4
+    libadwaita
+    pango
+  ];
+
+  __structuredAttrs = true;
+
+  passthru = {
+    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  };
+
+  meta = {
+    description = "Connect to Wi-Fi networks from QR codes";
+    homepage = "https://gitlab.gnome.org/World/Phosh/phosh-wifi-qr-connect";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "phosh-wifi-qr-connect";
+  };
+})
