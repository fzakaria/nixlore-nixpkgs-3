From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/25] libnotify: use finalAttrs
Date: Fri, 01 Jan 2027 18:29:46 +0000
Message-ID: <610238.patch.4945a2553afd@nixpkgs.nixlore.dev>
In-Reply-To: <610238@nixpkgs.nixlore.dev>
References: <610238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610238/commits/4945a2553afd193c5f3d78d83a4d4223b93a5bbb
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnotify/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libnotify/package.nix b/pkgs/by-name/li/libnotify/package.nix
index 9d71e6d6a59c..3ee5af7ec26d 100644
--- a/pkgs/by-name/li/libnotify/package.nix
+++ b/pkgs/by-name/li/libnotify/package.nix
@@ -17,7 +17,7 @@
   gobject-introspection,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libnotify";
   version = "0.8.9";
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/libnotify/${lib.versions.majorMinor version}/libnotify-${version}.tar.xz";
+    url = "mirror://gnome/sources/libnotify/${lib.versions.majorMinor finalAttrs.version}/libnotify-${finalAttrs.version}.tar.xz";
     hash = "sha256-yQa7CEAn6lEvlKYPv8DMjU8X5LTVJb7TcNB6bYcUySM=";
   };
 
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "libnotify";
       versionPolicy = "none";
     };
   };
@@ -74,4 +74,4 @@ stdenv.mkDerivation rec {
     mainProgram = "notify-send";
     platforms = lib.platforms.unix;
   };
-}
+})
