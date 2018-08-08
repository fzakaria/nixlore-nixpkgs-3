From: "Zack Grannan" <zgrannan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] remove makeWrapper
Date: Wed, 08 Aug 2018 01:12:29 +0000
Message-ID: <44652.patch.59fc5abcaf53@nixpkgs.nixlore.dev>
In-Reply-To: <44652@nixpkgs.nixlore.dev>
References: <44652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44652/commits/59fc5abcaf537d522aab359cdfc2029a4530f8cd
X-GitHub-Login: zgrannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/skypeforlinux/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
index 46ca1371b00d..ae94415f5726 100644
--- a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
+++ b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, dpkg, makeWrapper
+{ stdenv, fetchurl, dpkg
 , alsaLib, atk, cairo, cups, curl, dbus, expat, fontconfig, freetype, gdk_pixbuf, glib, glibc, gnome3
 , gtk3, libnotify, libpulseaudio, libsecret, libv4l, nspr, nss, pango, systemd, wrapGAppsHook, xorg }:
 
@@ -70,7 +70,7 @@ in stdenv.mkDerivation {
 
   nativeBuildInputs = [ wrapGAppsHook ];
 
-  buildInputs = [ dpkg gtk3 makeWrapper ];
+  buildInputs = [ dpkg gtk3 ];
 
   unpackPhase = "true";
   installPhase = ''
