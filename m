From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lact: install polkit policy
Date: Wed, 23 Dec 2026 19:21:35 +0000
Message-ID: <606584.patch.c565419ffeb6@nixpkgs.nixlore.dev>
In-Reply-To: <606584@nixpkgs.nixlore.dev>
References: <606584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606584/commits/c565419ffeb658887e37290b506b549ed824f4fa
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lact/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 840fb9467c4e..caaa2d7fb9b4 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -116,10 +116,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   postInstall = ''
-    install -Dm444 res/lactd.service -t $out/lib/systemd/system
-    install -Dm444 res/io.github.ilya_zlobintsev.LACT.desktop -t $out/share/applications
-    install -Dm444 res/io.github.ilya_zlobintsev.LACT.svg -t $out/share/icons/hicolor/scalable/apps
-    install -Dm444 res/io.github.ilya_zlobintsev.LACT.metainfo.xml -t $out/share/metainfo
+    make install-resources DESTDIR= PREFIX=$out
   '';
 
   preFixup = ''
