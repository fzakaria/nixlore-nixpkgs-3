From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/22] cemu-ti: install desktop entry
Date: Sat, 19 Dec 2026 14:19:32 +0000
Message-ID: <604678.patch.6ac6a6faedbd@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/6ac6a6faedbd3b67e1e1b32494e969ca033df9c6
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/ce/cemu-ti/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ce/cemu-ti/package.nix b/pkgs/by-name/ce/cemu-ti/package.nix
index 482698c245d3..9ee157b85baa 100644
--- a/pkgs/by-name/ce/cemu-ti/package.nix
+++ b/pkgs/by-name/ce/cemu-ti/package.nix
@@ -42,6 +42,15 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
   ];
 
+  postInstall = ''
+    install -Dm644 ../resources/linux/cemu.desktop -t $out/share/applications
+    install -Dm644 ../resources/linux/cemu.xml -t $out/share/mime/packages
+    for icon in ../resources/icons/linux/cemu-*.png; do
+      size=''${icon##*cemu-}
+      install -Dm644 "$icon" "$out/share/icons/hicolor/''${size%.png}/apps/cemu.png"
+    done
+  '';
+
   meta = {
     description = "Third-party TI-84 Plus CE / TI-83 Premium CE emulator, focused on developer features";
     mainProgram = "CEmu";
