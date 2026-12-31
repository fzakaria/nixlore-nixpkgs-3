From: "Craig Watt" <87949406+CraigWatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] dvdnavtex: reuse source tag in changelog URL
Date: Thu, 31 Dec 2026 20:10:03 +0000
Message-ID: <609935.patch.7d193ffe9aae@nixpkgs.nixlore.dev>
In-Reply-To: <609935@nixpkgs.nixlore.dev>
References: <609935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609935/commits/7d193ffe9aaec7b6569a66c52f59a8a8762ee855
X-GitHub-Login: CraigWatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guelakais <koroyeldiores@gmail.com>
---
 pkgs/by-name/dv/dvdnavtex/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dv/dvdnavtex/package.nix b/pkgs/by-name/dv/dvdnavtex/package.nix
index 3d9fea7d82d5..5861ccda7a5a 100644
--- a/pkgs/by-name/dv/dvdnavtex/package.nix
+++ b/pkgs/by-name/dv/dvdnavtex/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Extract DVD-Video titles as VOB files and count navigation packets";
     homepage = "https://github.com/CraigWatt/dvdnavtex";
-    changelog = "https://github.com/CraigWatt/dvdnavtex/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/CraigWatt/dvdnavtex/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.CraigWatt ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
