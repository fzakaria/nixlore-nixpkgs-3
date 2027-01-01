From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/25] gexiv2_0_10: use finalAttrs
Date: Fri, 01 Jan 2027 18:29:31 +0000
Message-ID: <610238.patch.ca2affb80248@nixpkgs.nixlore.dev>
In-Reply-To: <610238@nixpkgs.nixlore.dev>
References: <610238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610238/commits/ca2affb80248a4039c0a4cb54887228030e126a4
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gexiv2_0_10/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ge/gexiv2_0_10/package.nix b/pkgs/by-name/ge/gexiv2_0_10/package.nix
index 23579adef8af..800df1916ad3 100644
--- a/pkgs/by-name/ge/gexiv2_0_10/package.nix
+++ b/pkgs/by-name/ge/gexiv2_0_10/package.nix
@@ -17,7 +17,7 @@
   python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gexiv2";
   version = "0.14.6";
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gexiv2/${lib.versions.majorMinor version}/gexiv2-${version}.tar.xz";
+    url = "mirror://gnome/sources/gexiv2/${lib.versions.majorMinor finalAttrs.version}/gexiv2-${finalAttrs.version}.tar.xz";
     sha256 = "YGwoqq57Hz71yOq+Xn3/18WhyGbSW3Zx+4R/4oenK4s=";
   };
 
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
   passthru = {
     updateScript = gnome.updateScript {
       attrPath = "gexiv2_0_10";
-      packageName = pname;
+      packageName = "gexiv2";
       versionPolicy = "odd-unstable";
       freeze = true;
     };
@@ -94,4 +94,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     teams = [ lib.teams.gnome ];
   };
-}
+})
