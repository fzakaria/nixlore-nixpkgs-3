From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/25] glade: use finalAttrs
Date: Fri, 01 Jan 2027 18:29:32 +0000
Message-ID: <610238.patch.ea56e992384b@nixpkgs.nixlore.dev>
In-Reply-To: <610238@nixpkgs.nixlore.dev>
References: <610238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610238/commits/ea56e992384b279ade2a2a8ef9ab99acee529096
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glade/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gl/glade/package.nix b/pkgs/by-name/gl/glade/package.nix
index 68604106d021..2ed1c8ad6b5f 100644
--- a/pkgs/by-name/gl/glade/package.nix
+++ b/pkgs/by-name/gl/glade/package.nix
@@ -25,12 +25,12 @@
   gsettings-desktop-schemas,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "glade";
   version = "3.40.0";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/glade/${lib.versions.majorMinor version}/glade-${version}.tar.xz";
+    url = "mirror://gnome/sources/glade/${lib.versions.majorMinor finalAttrs.version}/glade-${finalAttrs.version}.tar.xz";
     sha256 = "McmtrqhJlyq5UXtWThmsGZd8qXdYsQntwxZwCPU+PZw=";
   };
 
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "glade";
     };
   };
 
@@ -85,4 +85,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.lgpl2;
     platforms = lib.platforms.unix;
   };
-}
+})
