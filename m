From: "Christopher A. Williamson" <home@chrisaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix autostart path
Date: Sun, 08 Dec 2019 16:54:35 +0000
Message-ID: <75269.patch.ddb43594ff71@nixpkgs.nixlore.dev>
In-Reply-To: <75269@nixpkgs.nixlore.dev>
References: <75269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75269/commits/ddb43594ff717e9488e6c39f6ff84d5aacfe2cb1
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/instant-messengers/rambox/pro.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/rambox/pro.nix b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
index db709886f474..88be64933dc2 100644
--- a/pkgs/applications/networking/instant-messengers/rambox/pro.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation rec {
 
     asar e resources/app.asar $out/resources
 
+    substituteInPlace "$out/resources/dist/electron/main.js" \
+      --replace ",isHidden:" ",path:\"$out/bin/ramboxpro\",isHidden:"
+
     cp $desktopItem/share/applications/* $out/share/applications
     cp $out/resources/dist/electron/imgs/256x256.png $out/share/icons/hicolor/256x256/apps/ramboxpro.png
     cp $out/resources/dist/electron/imgs/256x256.png $out/resources/dist/renderer/assets/images/app/icon.png
