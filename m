From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/25] lightsoff: use finalAttrs
Date: Fri, 01 Jan 2027 18:29:47 +0000
Message-ID: <610238.patch.fea559b5e855@nixpkgs.nixlore.dev>
In-Reply-To: <610238@nixpkgs.nixlore.dev>
References: <610238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610238/commits/fea559b5e85570c634730e60d0c6c148f16362ea
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightsoff/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/lightsoff/package.nix b/pkgs/by-name/li/lightsoff/package.nix
index 6a78861696b2..006504e0c29f 100644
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
 
@@ -65,4 +64,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2;
     platforms = lib.platforms.unix;
   };
-}
+})
