From: "Mitch Tishmack" <mitch.tishmack@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audiofile: update to work on osx
Date: Tue, 01 Dec 2015 20:17:40 +0000
Message-ID: <11391.patch.ca1a5190053e@nixpkgs.nixlore.dev>
In-Reply-To: <11391@nixpkgs.nixlore.dev>
References: <11391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11391/commits/ca1a5190053e7f70ff107cd8e99755e2e4573a4f
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audiofile/default.nix | 9 ++++++---
 pkgs/top-level/all-packages.nix                  | 4 +++-
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/audiofile/default.nix b/pkgs/development/libraries/audiofile/default.nix
index 1fe6d7b15a83..280f8db07b09 100644
--- a/pkgs/development/libraries/audiofile/default.nix
+++ b/pkgs/development/libraries/audiofile/default.nix
@@ -1,9 +1,12 @@
-{ stdenv, fetchurl, alsaLib }:
+{ stdenv, fetchurl, alsaLib,
+Cocoa, CoreServices, CoreAudio, AudioUnit }:
 
 stdenv.mkDerivation rec {
   name = "audiofile-0.3.6";
 
-  nativeBuildInputs = stdenv.lib.optional stdenv.isLinux alsaLib;
+  nativeBuildInputs = [] ++
+    stdenv.lib.optional stdenv.isLinux [alsaLib] ++
+    stdenv.lib.optional stdenv.isDarwin [Cocoa CoreServices CoreAudio AudioUnit];
 
   src = fetchurl {
     url = "http://audiofile.68k.org/${name}.tar.gz";
@@ -14,7 +17,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Library for reading and writing audio files in various formats";
-    homepage    = http://www.68k.org/~michael/audiofile/; 
+    homepage    = http://www.68k.org/~michael/audiofile/;
     license     = licenses.lgpl21Plus;
     maintainers = with maintainers; [ lovek323 ];
     platforms   = platforms.unix;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05a015d2e2ac..4ac13582fdd0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6044,7 +6044,9 @@ let
 
   aubio = callPackage ../development/libraries/aubio { };
 
-  audiofile = callPackage ../development/libraries/audiofile { };
+  audiofile = callPackage ../development/libraries/audiofile {
+    inherit (darwin.apple_sdk.frameworks) CoreAudio CoreServices AudioUnit Cocoa;
+  };
 
   babl = callPackage ../development/libraries/babl { };
 
