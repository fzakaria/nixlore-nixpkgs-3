From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] spice: cleanup features
Date: Tue, 07 May 2019 19:16:38 +0000
Message-ID: <61103.patch.edcda4bf5d7d@nixpkgs.nixlore.dev>
In-Reply-To: <61103@nixpkgs.nixlore.dev>
References: <61103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61103/commits/edcda4bf5d7d98240c2c246906fceb5cefff755d
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* disabled celt for opus
* enabled gstreamer support
---
 pkgs/development/libraries/spice/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/spice/default.nix b/pkgs/development/libraries/spice/default.nix
index 3e785f55dadd..902bc6a5560f 100644
--- a/pkgs/development/libraries/spice/default.nix
+++ b/pkgs/development/libraries/spice/default.nix
@@ -5,7 +5,6 @@
 , ninja
 , pkgconfig
 , pixman
-, celt_0_5_1
 , alsaLib
 , openssl
 , libXrandr
@@ -21,6 +20,9 @@
 , cyrus_sasl
 , libcacard
 , lz4
+, libopus
+, gst_all_1
+, orc
 }:
 
 stdenv.mkDerivation rec {
@@ -54,9 +56,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     alsaLib
-    celt_0_5_1
     cyrus_sasl
     glib
+    gst_all_1.gst-plugins-base
     libXext
     libXfixes
     libXinerama
@@ -64,8 +66,10 @@ stdenv.mkDerivation rec {
     libXrender
     libcacard
     libjpeg
+    libopus
     lz4
     openssl
+    orc
     pixman
     python3.pkgs.pyparsing
     zlib
@@ -75,8 +79,8 @@ stdenv.mkDerivation rec {
 
   mesonFlags = [
     "-Dauto_features=enabled"
-    "-Dopus=disabled"
-    "-Dgstreamer=no"
+    "-Dgstreamer=1.0"
+    "-Dcelt051=disabled"
   ];
 
   postInstall = ''
