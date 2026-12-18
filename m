From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mobile-broadband-provider-info: use finalAttrs
Date: Fri, 18 Dec 2026 20:56:36 +0000
Message-ID: <604399.patch.51332e0e6b74@nixpkgs.nixlore.dev>
In-Reply-To: <604399@nixpkgs.nixlore.dev>
References: <604399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604399/commits/51332e0e6b74c2cf4203bf5819b5a54ce4d5b4cd
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mo/mobile-broadband-provider-info/package.nix    | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix b/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
index d8ee237dcbc6..043286763942 100644
--- a/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
+++ b/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
@@ -9,12 +9,12 @@
   ninja,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mobile-broadband-provider-info";
   version = "20240407";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/mobile-broadband-provider-info/${finalAttrs.version}/mobile-broadband-provider-info-${finalAttrs.version}.tar.xz";
     hash = "sha256-ib/v8hX0v/jpw/8uwlJQ/bCA0R6b+lnG/HGYKsAcgUo=";
   };
 
@@ -26,15 +26,17 @@ stdenv.mkDerivation rec {
   ];
 
   passthru = {
-    updateScript = gnome.updateScript { packageName = pname; };
+    updateScript = gnome.updateScript {
+      packageName = "mobile-broadband-provider-info";
+    };
   };
 
   meta = {
     description = "Mobile broadband service provider database";
     homepage = "https://gitlab.gnome.org/GNOME/mobile-broadband-provider-info";
-    changelog = "https://gitlab.gnome.org/GNOME/mobile-broadband-provider-info/-/blob/${version}/NEWS?ref_type=tags";
+    changelog = "https://gitlab.gnome.org/GNOME/mobile-broadband-provider-info/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
     license = lib.licenses.publicDomain;
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.all;
   };
-}
+})
