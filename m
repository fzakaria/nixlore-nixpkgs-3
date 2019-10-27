From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] nx-libs: fix build
Date: Sun, 27 Oct 2019 10:49:52 +0000
Message-ID: <72074.patch.c94243f8cd3f@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/c94243f8cd3f91a9d801f3caf020ee29fc50d9e5
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/nx-libs/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/X11/nx-libs/default.nix b/pkgs/tools/X11/nx-libs/default.nix
index 07b58bcfad60..54ca55270e06 100644
--- a/pkgs/tools/X11/nx-libs/default.nix
+++ b/pkgs/tools/X11/nx-libs/default.nix
@@ -1,8 +1,10 @@
 { stdenv, autoconf, automake, fetchFromGitHub, libgcc, libjpeg_turbo,
   libpng, libtool, libxml2, pkgconfig, which, xorg }:
+
 stdenv.mkDerivation rec {
   pname = "nx-libs";
   version = "3.5.99.23";
+
   src = fetchFromGitHub {
     owner = "ArcticaProject";
     repo = "nx-libs";
@@ -25,12 +27,12 @@ stdenv.mkDerivation rec {
     ln -s libNX_X11.so.6.3.0
   '';
 
-  PREFIX=""; # Don't install to $out/usr/local
-  installPhase = ''
-    make DESTDIR="$out" install
-    # See:
-    # - https://salsa.debian.org/debian-remote-team/nx-libs/blob/bcc152100617dc59156015a36603a15db530a64f/debian/rules#L66-72
-    # - https://github.com/ArcticaProject/nx-libs/issues/652
+  installFlags = [ "PREFIX=" "DESTDIR=${placeholder "out"}" ];
+
+  # See:
+  # - https://salsa.debian.org/debian-remote-team/nx-libs/blob/bcc152100617dc59156015a36603a15db530a64f/debian/rules#L66-72
+  # - https://github.com/ArcticaProject/nx-libs/issues/652
+  postFixup = ''
     patchelf --remove-needed "libX11.so.6" $out/bin/nxagent
   '';
 
