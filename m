From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xpad: wrapGAppsHook is required
Date: Sun, 24 Sep 2017 00:12:16 +0000
Message-ID: <29720.patch.9702d2e57c84@nixpkgs.nixlore.dev>
In-Reply-To: <29720@nixpkgs.nixlore.dev>
References: <29720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29720/commits/9702d2e57c84ea241c4b8a9731cf0a8de4932264
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xpad/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/xpad/default.nix b/pkgs/applications/misc/xpad/default.nix
index 55ae0b666c78..01df5d32ab1a 100644
--- a/pkgs/applications/misc/xpad/default.nix
+++ b/pkgs/applications/misc/xpad/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, fetchurl, autoreconfHook, pkgconfig, glib, intltool, gtk3, gtksourceview }:
+{ stdenv, fetchurl
+, autoreconfHook, pkgconfig, wrapGAppsHook
+, glib, intltool, gtk3, gtksourceview }:
 
 stdenv.mkDerivation rec {
   name = "xpad-${version}";
@@ -9,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "02yikxg6z9bwla09ka001ppjlpbv5kbza3za9asazm5aiz376mkb";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+  nativeBuildInputs = [ autoreconfHook pkgconfig wrapGAppsHook ];
 
   buildInputs = [ glib intltool gtk3 gtksourceview ];
 
