From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/25] gsound: use finalAttrs
Date: Fri, 01 Jan 2027 18:29:36 +0000
Message-ID: <610238.patch.265cb5ad4ee4@nixpkgs.nixlore.dev>
In-Reply-To: <610238@nixpkgs.nixlore.dev>
References: <610238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610238/commits/265cb5ad4ee4972261ecd7d56d9b8a8dfbbe9eca
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsound/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gs/gsound/package.nix b/pkgs/by-name/gs/gsound/package.nix
index 2874beb92f91..14d55e17d5f7 100644
--- a/pkgs/by-name/gs/gsound/package.nix
+++ b/pkgs/by-name/gs/gsound/package.nix
@@ -13,12 +13,12 @@
   ninja,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gsound";
   version = "1.0.3";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gsound/${lib.versions.majorMinor version}/gsound-${version}.tar.xz";
+    url = "mirror://gnome/sources/gsound/${lib.versions.majorMinor finalAttrs.version}/gsound-${finalAttrs.version}.tar.xz";
     sha256 = "06l80xgykj7x1kqkjvcq06pwj2rmca458zvs053qc55x3sg06bfa";
   };
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "gsound";
       versionPolicy = "odd-unstable";
     };
   };
@@ -52,4 +52,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2;
     platforms = lib.platforms.unix;
   };
-}
+})
