From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/25] pangomm_2_48: use finalAttrs
Date: Fri, 01 Jan 2027 18:29:50 +0000
Message-ID: <610238.patch.b3e4c57cffc3@nixpkgs.nixlore.dev>
In-Reply-To: <610238@nixpkgs.nixlore.dev>
References: <610238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610238/commits/b3e4c57cffc3e4bb0aa7267faa08d13772ec56a9
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pangomm_2_48/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pangomm_2_48/package.nix b/pkgs/by-name/pa/pangomm_2_48/package.nix
index 5d3d291c65f9..13ed44e59c05 100644
--- a/pkgs/by-name/pa/pangomm_2_48/package.nix
+++ b/pkgs/by-name/pa/pangomm_2_48/package.nix
@@ -12,7 +12,7 @@
   gnome,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pangomm";
   version = "2.58.0";
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/pangomm/${lib.versions.majorMinor version}/pangomm-${version}.tar.xz";
+    url = "mirror://gnome/sources/pangomm/${lib.versions.majorMinor finalAttrs.version}/pangomm-${finalAttrs.version}.tar.xz";
     hash = "sha256-IXUUwaZQNcL85uaeM7DZK6+iWUzEdOmVpEc0QbEPOjM=";
   };
 
@@ -66,4 +66,4 @@ stdenv.mkDerivation rec {
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.unix;
   };
-}
+})
