From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] cryptomator: add mime file for c9r files
Date: Sat, 19 Dec 2026 17:10:44 +0000
Message-ID: <604730.patch.996d675c34e3@nixpkgs.nixlore.dev>
In-Reply-To: <604730@nixpkgs.nixlore.dev>
References: <604730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604730/commits/996d675c34e33c0bf7f031a6d05a78922f04992a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e407cecfba117b94ab501c93bb35d988b361cc0d)
---
 pkgs/by-name/cr/cryptomator/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cr/cryptomator/package.nix b/pkgs/by-name/cr/cryptomator/package.nix
index b788aa1f008e..03dad9c50440 100644
--- a/pkgs/by-name/cr/cryptomator/package.nix
+++ b/pkgs/by-name/cr/cryptomator/package.nix
@@ -66,6 +66,7 @@ maven.buildMavenPackage (finalAttrs: {
     cp ${finalAttrs.src}/dist/linux/common/org.cryptomator.Cryptomator.desktop $out/share/applications/org.cryptomator.Cryptomator.desktop
     cp ${finalAttrs.src}/dist/linux/common/org.cryptomator.Cryptomator.metainfo.xml $out/share/metainfo/org.cryptomator.Cryptomator.metainfo.xml
     cp ${finalAttrs.src}/dist/linux/common/application-vnd.cryptomator.vault.xml $out/share/mime/packages/application-vnd.cryptomator.vault.xml
+    cp ${finalAttrs.src}/dist/linux/common/application-vnd.cryptomator.encrypted.xml $out/share/mime/packages/application-vnd.cryptomator.encrypted.xml
 
     runHook postInstall
   '';
