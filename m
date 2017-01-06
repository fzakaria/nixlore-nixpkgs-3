From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] transmission: add enableSystemd flag
Date: Fri, 06 Jan 2017 18:04:19 +0000
Message-ID: <21720.patch.cae067f17a8c@nixpkgs.nixlore.dev>
In-Reply-To: <21720@nixpkgs.nixlore.dev>
References: <21720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21720/commits/cae067f17a8c592d716a6ad2c1a6be2ff79f7c55
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This flag can be used to enable systemd daemon support in transmission.
---
 .../applications/networking/p2p/transmission/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
index b85970df4b4a..fcf9225c3aab 100644
--- a/pkgs/applications/networking/p2p/transmission/default.nix
+++ b/pkgs/applications/networking/p2p/transmission/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchurl, pkgconfig, intltool, file, makeWrapper
 , openssl, curl, libevent, inotify-tools, systemd, zlib
 , enableGTK3 ? false, gtk3
+, enableSystemd ? stdenv.isLinux
 }:
 
 let
@@ -19,7 +20,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ pkgconfig intltool file openssl curl libevent inotify-tools zlib ]
     ++ optionals enableGTK3 [ gtk3 makeWrapper ]
-    ++ optional stdenv.isLinux systemd;
+    ++ optionals enableSystemd [ systemd ]
 
   postPatch = ''
     substituteInPlace ./configure \
@@ -27,8 +28,10 @@ stdenv.mkDerivation rec {
       --replace "/usr/bin/file"     "${file}/bin/file"
   '';
 
-  configureFlags = [ "--with-systemd-daemon" ]
-    ++ [ "--enable-cli" ]
+  configureFlags = [
+      "--enable-cli"
+    ]
+    ++ optional enableSystemd "--with-systemd-daemon"
     ++ optional enableGTK3 "--with-gtk";
 
   preFixup = optionalString enableGTK3 /* gsettings schemas for file dialogues */ ''
