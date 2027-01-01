From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/25] lightsoff: use finalAttrs
Date: Fri, 01 Jan 2027 18:29:47 +0000
Message-ID: <610238.patch.a439eee1aeb5@nixpkgs.nixlore.dev>
In-Reply-To: <610238@nixpkgs.nixlore.dev>
References: <610238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610238/commits/a439eee1aeb5cd6884df6c6a4eda8a5333fc0cec
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightsoff/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/lightsoff/package.nix b/pkgs/by-name/li/lightsoff/package.nix
index 6a78861696b2..7525c4fe5efc 100644
--- a/pkgs/by-name/li/lightsoff/package.nix
+++ b/pkgs/by-name/li/lightsoff/package.nix
@@ -8,7 +8,6 @@
   gtk4,
   libadwaita,
   gnome,
-  gdk-pixbuf,
   wrapGAppsHook4,
   gettext,
   itstool,
@@ -18,12 +17,12 @@
   python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lightsoff";
   version = "50.0";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/lightsoff/${lib.versions.major version}/lightsoff-${version}.tar.xz";
+    url = "mirror://gnome/sources/lightsoff/${lib.versions.major finalAttrs.version}/lightsoff-${finalAttrs.version}.tar.xz";
     hash = "sha256-uqDBdDHoXu7eXmSfUxYvcLTrHnx6bxak7KowJ7ZTFXg=";
   };
 
@@ -58,11 +57,11 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = "https://gitlab.gnome.org/GNOME/lightsoff";
-    changelog = "https://gitlab.gnome.org/GNOME/lightsoff/-/blob/${version}/NEWS?ref_type=tags";
+    changelog = "https://gitlab.gnome.org/GNOME/lightsoff/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
     description = "Puzzle game, where the objective is to turn off all of the tiles on the board";
     mainProgram = "lightsoff";
     teams = [ lib.teams.gnome ];
     license = lib.licenses.gpl2;
     platforms = lib.platforms.unix;
   };
-}
+})
