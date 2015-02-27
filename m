From: "Marius Bakke" <m.bakke@warwick.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Rofi: update to 0.15.2
Date: Fri, 27 Feb 2015 14:22:24 +0000
Message-ID: <6588.patch.fe1243cc8ee3@nixpkgs.nixlore.dev>
In-Reply-To: <6588@nixpkgs.nixlore.dev>
References: <6588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6588/commits/fe1243cc8ee3c8e9f5a3451b159138744525b572
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

requires >=automake-1.14
---
 pkgs/applications/misc/rofi/default.nix | 12 ++++++++----
 pkgs/top-level/all-packages.nix         |  4 +++-
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
index 74a2b8a896c3..1bbe026cfebd 100644
--- a/pkgs/applications/misc/rofi/default.nix
+++ b/pkgs/applications/misc/rofi/default.nix
@@ -1,22 +1,26 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig
+{ stdenv, fetchFromGitHub, autoconf, automake, pkgconfig
 , libX11, libXinerama, libXft, pango
 , i3Support ? false, i3
 }:
 
 stdenv.mkDerivation rec {
-  version = "0.15.1";
   name = "rofi-${version}";
+  version = "0.15.2";
 
   src = fetchFromGitHub {
     repo = "rofi";
     owner = "DaveDavenport";
     rev = "${version}";
-    sha256 = "11fg85xg7mpw9vldmp163c9y398nvbilwqsl06ms0xbbmpyc2hgz";
+    sha256 = "0b8k5g2fpqrz1yac09kmfk4caxcc107qq4yhncnl159xdxw66vz8";
   };
 
-  buildInputs = [ libX11 libXinerama libXft pango autoreconfHook pkgconfig
+  buildInputs = [ autoconf automake pkgconfig libX11 libXinerama libXft pango
                 ] ++ stdenv.lib.optional i3Support i3;
 
+  preConfigure = ''
+    autoreconf -vif
+  '';
+
   meta = {
       description = "Window switcher, run dialog and dmenu replacement";
       homepage = https://davedavenport.github.io/rofi;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04263eabfdbb..9b2789932ea0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11298,7 +11298,9 @@ let
     qt = qt4;
   });
 
-  rofi = callPackage ../applications/misc/rofi { };
+  rofi = callPackage ../applications/misc/rofi {
+    automake = automake114x;
+  };
 
   rsync = callPackage ../applications/networking/sync/rsync {
     enableACLs = !(stdenv.isDarwin || stdenv.isSunOS || stdenv.isFreeBSD);
