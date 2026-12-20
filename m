From: "Felix Becker" <felix+git@becker.koeln>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brabbel: init at 0.2.4
Date: Sun, 20 Dec 2026 11:01:47 +0000
Message-ID: <605023.patch.cffccac2c7a2@nixpkgs.nixlore.dev>
In-Reply-To: <605023@nixpkgs.nixlore.dev>
References: <605023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605023/commits/cffccac2c7a288e27d098b2ba2880175777b37f5
X-GitHub-Login: devfbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/br/brabbel/package.nix | 65 +++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/br/brabbel/package.nix

diff --git a/pkgs/by-name/br/brabbel/package.nix b/pkgs/by-name/br/brabbel/package.nix
new file mode 100644
index 000000000000..5bbbd68fc4e3
--- /dev/null
+++ b/pkgs/by-name/br/brabbel/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  gtk4,
+  libadwaita,
+  libopus,
+  pipewire,
+  adwaita-icon-theme,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "brabbel";
+  version = "0.2.4";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "devfbe";
+    repo = "brabbel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KkRcXXTgug/VVWA/9ZbljsOf6Hopn+UvlcVMf25OAn8=";
+  };
+
+  cargoHash = "sha256-xWMIa1SY6PoBkroU6Uf7YIlhCC0Xgoe4xJCExBpJ9Ro=";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    wrapGAppsHook4
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    libopus
+    pipewire
+    adwaita-icon-theme
+  ];
+
+  postInstall = ''
+    install -Dm644 data/io.github.devfbe.Brabbel.desktop -t $out/share/applications
+    install -Dm644 data/io.github.devfbe.Brabbel.metainfo.xml -t $out/share/metainfo
+    cp -r data/icons $out/share/icons
+    desktop-file-validate $out/share/applications/*.desktop
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Mumble client for the Linux desktop";
+    homepage = "https://github.com/devfbe/brabbel";
+    changelog = "https://github.com/devfbe/brabbel/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ devfbe ];
+    mainProgram = "brabbel";
+    platforms = lib.platforms.linux;
+  };
+})
