From: "Tadas Barzdzius" <retrry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add udev to dependencies and remove workaround
Date: Mon, 30 Mar 2015 12:57:50 +0000
Message-ID: <7086.patch.acbbb0162778@nixpkgs.nixlore.dev>
In-Reply-To: <7086@nixpkgs.nixlore.dev>
References: <7086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7086/commits/acbbb01627780dba661e811516c62b1413fd921a
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotify/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
index 162de7b7ef93..dfcc630ef376 100644
--- a/pkgs/applications/audio/spotify/default.nix
+++ b/pkgs/applications/audio/spotify/default.nix
@@ -11,6 +11,7 @@ let
     else "0.9.17.1.g9b85d43.7";
 
   deps = [
+    udev
     alsaLib
     atk
     cairo
@@ -90,9 +91,6 @@ stdenv.mkDerivation {
       ln -s ${nspr}/lib/libplc4.so $libdir/libplc4.so.0d
       ''}
 
-      # Work around Spotify trying to open libudev.so.1
-      ln -s ${udev}/lib/libudev.so.1 $libdir/libudev.so.1
-
       mkdir -p $out/bin
 
       rpath="$out/spotify-client/Data:$libdir:$out/spotify-client:${stdenv.gcc.gcc}/lib64"
