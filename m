From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wiiudownloader-unwrapped: init at 3.3
Date: Sun, 20 Dec 2026 18:13:58 +0000
Message-ID: <605149.patch.ea19eb522c27@nixpkgs.nixlore.dev>
In-Reply-To: <605149@nixpkgs.nixlore.dev>
References: <605149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605149/commits/ea19eb522c272a4b3b6f8d38d49e4199554a5768
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wi/wiiudownloader-unwrapped/package.nix   | 70 +++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/wi/wiiudownloader-unwrapped/package.nix

diff --git a/pkgs/by-name/wi/wiiudownloader-unwrapped/package.nix b/pkgs/by-name/wi/wiiudownloader-unwrapped/package.nix
new file mode 100644
index 000000000000..6dd153bde7d2
--- /dev/null
+++ b/pkgs/by-name/wi/wiiudownloader-unwrapped/package.nix
@@ -0,0 +1,70 @@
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
+  nix-update-script,
+  pkg-config,
+  stdenvNoCC,
+  wrapGAppsHook4,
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
+  ''
+  # darwin isn't case sensitive (usually), only do this on linux
+  + lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
+    ln -s $out/bin/WiiUDownloader $out/bin/wiiudownloader
+  '';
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
