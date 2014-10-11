From: "rejuvyesh" <mail@rejuvyesh.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update xmobar to 0.22
Date: Sat, 11 Oct 2014 05:27:28 +0000
Message-ID: <4468.patch.e4ebfed4711b@nixpkgs.nixlore.dev>
In-Reply-To: <4468@nixpkgs.nixlore.dev>
References: <4468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4468/commits/e4ebfed4711b68d77f04bad67660762baba8d0eb
X-GitHub-Login: rejuvyesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xmobar/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/xmobar/default.nix b/pkgs/applications/misc/xmobar/default.nix
index 8d73dfebb188..a3d65e2c75f7 100644
--- a/pkgs/applications/misc/xmobar/default.nix
+++ b/pkgs/applications/misc/xmobar/default.nix
@@ -3,13 +3,13 @@
 { cabal, alsaCore, alsaMixer, dbus, filepath, hinotify, HTTP
 , libmpd, libXrandr, mtl, parsec, regexCompat, stm, time
 , timezoneOlson, timezoneSeries, utf8String, wirelesstools, X11
-, X11Xft
+, X11Xft, Xpm
 }:
 
 cabal.mkDerivation (self: {
   pname = "xmobar";
-  version = "0.21";
-  sha256 = "1h0gsb808zm4j4kmw7fl4339wllc16ldy1ki96l8w3fvj30bcxpm";
+  version = "0.22";
+  sha256 = "158q2mcdn58jjli3wh3zlcjchrzz9krdgvx39n8qdl6a9pgmf8bd";
   isLibrary = false;
   isExecutable = true;
   buildDepends = [
@@ -17,7 +17,7 @@ cabal.mkDerivation (self: {
     regexCompat stm time timezoneOlson timezoneSeries utf8String X11
     X11Xft
   ];
-  extraLibraries = [ libXrandr wirelesstools ];
+  extraLibraries = [ libXrandr wirelesstools Xpm ];
   configureFlags = "-fall_extensions";
   meta = {
     homepage = "http://xmobar.org";
