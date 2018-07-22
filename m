From: "Zack Grannan" <zgrannan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skypeforlinux: 8.18.06 -> 8.20.0.9
Date: Sun, 22 Jul 2018 05:46:13 +0000
Message-ID: <43956.patch.6f751b77248b@nixpkgs.nixlore.dev>
In-Reply-To: <43956@nixpkgs.nixlore.dev>
References: <43956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43956/commits/6f751b77248b0801ba35befb4ad3749a0400a524
X-GitHub-Login: zgrannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/skypeforlinux/default.nix          | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
index fc8a601f1bea..02ca99d6c437 100644
--- a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
+++ b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, dpkg, makeWrapper
 , alsaLib, atk, cairo, cups, curl, dbus, expat, fontconfig, freetype, glib, glibc, gnome2
-, libnotify, libpulseaudio, libsecret, libstdcxx5, libv4l, nspr, nss, systemd, xorg }:
+, gtk3, libnotify, libpulseaudio, libsecret, libstdcxx5, libv4l, nspr, nss, systemd, xorg }:
 
 let
 
   # Please keep the version x.y.0.z and do not update to x.y.76.z because the
   # source of the latter disappears much faster.
-  version = "8.18.0.6";
+  version = "8.20.0.9";
 
   rpath = stdenv.lib.makeLibraryPath [
     alsaLib
@@ -20,11 +20,11 @@ let
     freetype
     glib
     glibc
+    gtk3
     libsecret
 
     gnome2.GConf
     gnome2.gdk_pixbuf
-    gnome2.gtk
     gnome2.pango
 
     gnome2.gnome-keyring
@@ -57,7 +57,7 @@ let
     if stdenv.system == "x86_64-linux" then
       fetchurl {
         url = "https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb";
-        sha256 = "193icz1s385d25qzm5vx58h66m4hfwwmkavn0p3w6631gj617hig";
+        sha256 = "0hq6adbl2zyn1y3yplhg8iix49q2xyafwjqpkczlizkx7qa4llk1";
       }
     else
       throw "Skype for linux is not supported on ${stdenv.system}";
