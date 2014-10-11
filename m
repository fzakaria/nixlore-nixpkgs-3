From: "rejuvyesh" <mail@rejuvyesh.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_correct_lib_name_from_Xpm_=E2=86=92_libXpm?=
Date: Sat, 11 Oct 2014 05:27:29 +0000
Message-ID: <4468.patch.997e7a2db460@nixpkgs.nixlore.dev>
In-Reply-To: <4468@nixpkgs.nixlore.dev>
References: <4468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4468/commits/997e7a2db4602b48bd2af0903b9e4deab59cbcf0
X-GitHub-Login: rejuvyesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xmobar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/xmobar/default.nix b/pkgs/applications/misc/xmobar/default.nix
index a3d65e2c75f7..461921f74095 100644
--- a/pkgs/applications/misc/xmobar/default.nix
+++ b/pkgs/applications/misc/xmobar/default.nix
@@ -3,7 +3,7 @@
 { cabal, alsaCore, alsaMixer, dbus, filepath, hinotify, HTTP
 , libmpd, libXrandr, mtl, parsec, regexCompat, stm, time
 , timezoneOlson, timezoneSeries, utf8String, wirelesstools, X11
-, X11Xft, Xpm
+, X11Xft, libXpm
 }:
 
 cabal.mkDerivation (self: {
@@ -17,7 +17,7 @@ cabal.mkDerivation (self: {
     regexCompat stm time timezoneOlson timezoneSeries utf8String X11
     X11Xft
   ];
-  extraLibraries = [ libXrandr wirelesstools Xpm ];
+  extraLibraries = [ libXrandr wirelesstools libXpm ];
   configureFlags = "-fall_extensions";
   meta = {
     homepage = "http://xmobar.org";
