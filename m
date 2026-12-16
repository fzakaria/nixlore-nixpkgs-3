From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] twemoji-color-font: use installFonts
Date: Wed, 16 Dec 2026 23:28:30 +0000
Message-ID: <603449.patch.4a05def31d37@nixpkgs.nixlore.dev>
In-Reply-To: <603449@nixpkgs.nixlore.dev>
References: <603449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603449/commits/4a05def31d37e6b6468f45ba43c143a2fe00ae0b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twemoji-color-font/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tw/twemoji-color-font/package.nix b/pkgs/by-name/tw/twemoji-color-font/package.nix
index f3db120f1c8c..bd7cd122afcc 100644
--- a/pkgs/by-name/tw/twemoji-color-font/package.nix
+++ b/pkgs/by-name/tw/twemoji-color-font/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchzip,
   nix-update-script,
+  installFonts,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,12 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Xy6Lkm340ldm9ssQWn/eRFIJ5kyhYaXPNy/Y/9vUt40=";
   };
 
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 TwitterColorEmoji-SVGinOT.ttf $out/share/fonts/truetype/TwitterColorEmoji-SVGinOT.ttf
-    install -Dm644 fontconfig/46-twemoji-color.conf $out/etc/fonts/conf.d/46-twemoji-color.conf
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   passthru.updateScript = nix-update-script { };
 
