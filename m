From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wiiudownloader-unwrapped: init at 3.3
Date: Sun, 20 Dec 2026 18:13:58 +0000
Message-ID: <605149.patch.48da26e3583e@nixpkgs.nixlore.dev>
In-Reply-To: <605149@nixpkgs.nixlore.dev>
References: <605149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605149/commits/48da26e3583ed805380ebc7dc8a1c0df11b37a0d
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wi/wiiudownloader-unwrapped/package.nix   | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/wi/wiiudownloader-unwrapped/package.nix

diff --git a/pkgs/by-name/wi/wiiudownloader-unwrapped/package.nix b/pkgs/by-name/wi/wiiudownloader-unwrapped/package.nix
new file mode 100644
index 000000000000..6683daa02b0a
--- /dev/null
+++ b/pkgs/by-name/wi/wiiudownloader-unwrapped/package.nix
@@ -0,0 +1,71 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  gdk-pixbuf,
+  glib,
+  gobject-introspection,
+  gtk4,
+  graphene,
+  lib,
+  libadwaita,
+  pkg-config,
+  wrapGAppsHook4,
+  nix-update-script,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "wiiudownloader-unwrapped";
+  version = "3.3";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Xpl0itU";
+    repo = "WiiUDownloader";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7Fa65cOBK229HNkZHkILzLv+2ceF2Y4HUeqTBUMw2r0=";
+  };
+
+  vendorHash = "sha256-FiT+YvXdv291ACO85L3DEW5W8OK85hybVMAH6A2hCQI=";
+
+  modRoot = "cmd/WiiUDownloader";
+
+  buildInputs = [
+    gdk-pixbuf
+    glib
+    gobject-introspection
+    gtk4
+    graphene
+    libadwaita
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  postInstall = ''
+    install -Dm644 ../../data/WiiUDownloader.svg $out/share/icons/hicolor/scalable/apps/WiiUDownloader.svg
+
+    ln -s $out/bin/WiiUDownloader $out/bin/wiiudownloader
+  '';
+
+  nativeCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cross-platform Wii U NUS downloader for Windows, macOS & Linux";
+    homepage = "https://github.com/Xpl0itU/WiiUDownloader";
+    changelog = "https://github.com/Xpl0itU/WiiUDownloader/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      hughobrien
+      poz
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "WiiUDownloader";
+  };
+})
