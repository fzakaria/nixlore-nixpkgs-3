From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/25] libchamplain_libsoup3: use finalAttrs
Date: Fri, 01 Jan 2027 18:29:39 +0000
Message-ID: <610238.patch.7dc658489ec7@nixpkgs.nixlore.dev>
In-Reply-To: <610238@nixpkgs.nixlore.dev>
References: <610238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610238/commits/7dc658489ec74872dffad149ea1fb667bc3f439b
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libchamplain_libsoup3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libchamplain_libsoup3/package.nix b/pkgs/by-name/li/libchamplain_libsoup3/package.nix
index b420982a410b..687521ff90e5 100644
--- a/pkgs/by-name/li/libchamplain_libsoup3/package.nix
+++ b/pkgs/by-name/li/libchamplain_libsoup3/package.nix
@@ -19,7 +19,7 @@
   gobject-introspection, # , libmemphis
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libchamplain";
   version = "0.12.21";
 
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/libchamplain/${lib.versions.majorMinor finalAttrs.version}/libchamplain-${finalAttrs.version}.tar.xz";
     sha256 = "qRXNFyoMUpRMVXn8tGg/ioeMVxv16SglS12v78cn5ac=";
   };
 
@@ -93,4 +93,4 @@ stdenv.mkDerivation rec {
     ];
     platforms = lib.platforms.unix;
   };
-}
+})
