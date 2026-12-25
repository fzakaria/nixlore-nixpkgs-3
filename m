From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/54] libimagequant: use meta.pkgConfigModules
Date: Fri, 25 Dec 2026 13:44:16 +0000
Message-ID: <607221.patch.8a82c3501e0e@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/8a82c3501e0e601ee08e55953bfbdb8b546e218d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134416.GqtdEi6ExIP-WGjhkLSY0IpaX0Wzue8nqSs32yxdQcU@z>

---
 pkgs/by-name/li/libimagequant/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libimagequant/package.nix b/pkgs/by-name/li/libimagequant/package.nix
index 5d56c4c2266d..901c77709123 100644
--- a/pkgs/by-name/li/libimagequant/package.nix
+++ b/pkgs/by-name/li/libimagequant/package.nix
@@ -53,10 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     inherit vips;
     inherit (python3.pkgs) pillow;
 
-    pkg-config = testers.hasPkgConfigModules {
-      package = libimagequant;
-      moduleNames = [ "imagequant" ];
-    };
+    pkg-config = testers.hasPkgConfigModules { package = libimagequant; };
   };
 
   meta = {
@@ -66,5 +63,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ ma9e ];
+    pkgConfigModules = [ "imagequant" ];
   };
 })
