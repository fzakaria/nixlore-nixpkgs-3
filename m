From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/25] gnome-video-effects: use finalAttrs
Date: Fri, 01 Jan 2027 18:29:34 +0000
Message-ID: <610238.patch.d6cf078534ae@nixpkgs.nixlore.dev>
In-Reply-To: <610238@nixpkgs.nixlore.dev>
References: <610238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610238/commits/d6cf078534ae1b59ab977878bf14193dde90c7d3
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-video-effects/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-video-effects/package.nix b/pkgs/by-name/gn/gnome-video-effects/package.nix
index c916ef658edd..e58bde82001b 100644
--- a/pkgs/by-name/gn/gnome-video-effects/package.nix
+++ b/pkgs/by-name/gn/gnome-video-effects/package.nix
@@ -9,12 +9,12 @@
   gnome,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-video-effects";
   version = "0.6.0";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gnome-video-effects/${lib.versions.majorMinor version}/gnome-video-effects-${version}.tar.xz";
+    url = "mirror://gnome/sources/gnome-video-effects/${lib.versions.majorMinor finalAttrs.version}/gnome-video-effects-${finalAttrs.version}.tar.xz";
     sha256 = "166utGs/WoMvsuDZC0K/jGFgICylKsmt0Xr84ZLjyKg=";
   };
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "gnome-video-effects";
       versionPolicy = "none";
     };
   };
@@ -39,4 +39,4 @@ stdenv.mkDerivation rec {
     teams = [ lib.teams.gnome ];
     license = lib.licenses.gpl2;
   };
-}
+})
