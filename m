From: "lassulus" <lassulus@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] vbam: svn-1507 -> unstable-2017-09-04
Date: Sun, 15 Oct 2017 20:32:48 +0000
Message-ID: <30448.patch.c81b036f7395@nixpkgs.nixlore.dev>
In-Reply-To: <30448@nixpkgs.nixlore.dev>
References: <30448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30448/commits/c81b036f73953f23df6f1db5bad5ae853920bcc7
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2524e4cfd5d49bfed0a7472dcd820147e3855f66)
---
 pkgs/misc/emulators/vbam/default.nix | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/misc/emulators/vbam/default.nix b/pkgs/misc/emulators/vbam/default.nix
index 8ef64a11a177..9f1cbdf39089 100644
--- a/pkgs/misc/emulators/vbam/default.nix
+++ b/pkgs/misc/emulators/vbam/default.nix
@@ -1,9 +1,10 @@
 { stdenv
 , cairo
 , cmake
-, fetchsvn
+, fetchFromGitHub
 , ffmpeg
 , gettext
+, gtk2-x11
 , libpng
 , libpthreadstubs
 , libXdmcp
@@ -11,18 +12,21 @@
 , mesa
 , openal
 , pkgconfig
-, SDL
+, SDL2
+, sfml
 , wxGTK
 , zip
 , zlib
 }:
 
-stdenv.mkDerivation {
-  name = "VBAM-1507";
-  src = fetchsvn {
-    url = "svn://svn.code.sf.net/p/vbam/code/trunk";
-    rev = 1507;
-    sha256 = "0fqvgi5s0sacqr9yi7kv1klqlvfzr13sjq5ikipirz0jv50kjxa7";
+stdenv.mkDerivation rec {
+  name = "visualboyadvance-m-${version}";
+  version = "unstable-2017-09-04";
+  src = fetchFromGitHub {
+    owner = "visualboyadvance-m";
+    repo = "visualboyadvance-m";
+    rev = "ceef480";
+    sha256 = "1lpmlj8mv6fwlfg9m58hzggx8ld6cnjvaqx5ka5sffxd9v95qq2l";
   };
 
   buildInputs = [
@@ -30,14 +34,12 @@ stdenv.mkDerivation {
     cmake
     ffmpeg
     gettext
-    libpng
-    libpthreadstubs
-    libXdmcp
-    libxshmfence
+    gtk2-x11
     mesa
     openal
     pkgconfig
-    SDL
+    SDL2
+    sfml
     wxGTK
     zip
     zlib
