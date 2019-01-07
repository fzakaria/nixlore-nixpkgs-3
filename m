From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update wavesurfer
Date: Mon, 07 Jan 2019 17:55:44 +0000
Message-ID: <53584.patch.d41121dcc45b@nixpkgs.nixlore.dev>
In-Reply-To: <53584@nixpkgs.nixlore.dev>
References: <53584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53584/commits/d41121dcc45b863a53550b21757aa19ef37dedc3
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/audio/wavesurfer/default.nix | 11 ++++++-----
 pkgs/development/libraries/snack/default.nix        |  6 +++++-
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/audio/wavesurfer/default.nix b/pkgs/applications/misc/audio/wavesurfer/default.nix
index 0add5ed78cc5..d585ccbf0ba1 100644
--- a/pkgs/applications/misc/audio/wavesurfer/default.nix
+++ b/pkgs/applications/misc/audio/wavesurfer/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, snack, tcl, tk, makeWrapper }:
 
 stdenv.mkDerivation {
-  name = "wavesurfer-1.8.5";
+  name = "wavesurfer-1.8.8p5";
 
   src = fetchurl {
-    url = https://www.speech.kth.se/wavesurfer/wavesurfer-1.8.5.tar.gz;
-    sha256 = "1yx9s1j47cq0v40cwq2gn7bdizpw46l95ba4zl9z4gg31mfvm807";
+    url = mirror://sourceforce/wavesurfer/wavesurfer/1.8.8p5/wavesurfer-1.8.8p5-src.tgz;
+    sha256 = "06k1zg7pkz67c9k99hqa0mbx2pd4nyfw3jax93vp04fx8w8hcmmf";
   };
 
   buildInputs = [ snack tcl tk makeWrapper ];
@@ -14,8 +14,9 @@ stdenv.mkDerivation {
     mkdir -p $out/{bin,nix-support,share/wavesurfer/}
     mv doc $out/share/wavesurfer
     mv * $out/nix-support
-    ln -s $out/{nix-support,bin}/wavesurfer.tcl
-    wrapProgram "$out/nix-support/wavesurfer.tcl"  \
+    ln -s $out/{nix-support/src/app-wavesurfer,bin}/wavesurfer.tcl
+    chmod +x "$out/nix-support/src/app-wavesurfer/wavesurfer.tcl"
+    wrapProgram "$out/nix-support/src/app-wavesurfer/wavesurfer.tcl"  \
                  --set TCLLIBPATH "${snack}/lib" \
                  --prefix PATH : "${stdenv.lib.makeBinPath [ tcl tk ]}"
   '';
diff --git a/pkgs/development/libraries/snack/default.nix b/pkgs/development/libraries/snack/default.nix
index acf10cc497c8..8eb08da91393 100644
--- a/pkgs/development/libraries/snack/default.nix
+++ b/pkgs/development/libraries/snack/default.nix
@@ -12,7 +12,11 @@ stdenv.mkDerivation {
 
   configureFlags = [ "--with-tcl=${tcl}/lib" "--with-tk=${tk}/lib" ];
 
-  postUnpack = ''sourceRoot="$sourceRoot/unix"'';
+  # math.h must be before the #define rounds
+  postUnpack = ''
+    sourceRoot="$sourceRoot/unix"
+    sed -i -e '/#include "math.h"/d' -e '1s@$@\n#include "math.h"@' $sourceRoot/../generic/jkFormatMP3.c
+    '';
 
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ python tcl tk vorbis-tools xlibsWrapper ];
