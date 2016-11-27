From: "Alex Ivanov" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] genymotion: add menu item
Date: Sun, 27 Nov 2016 10:36:11 +0000
Message-ID: <20749.patch.244f0456f060@nixpkgs.nixlore.dev>
In-Reply-To: <20749@nixpkgs.nixlore.dev>
References: <20749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20749/commits/244f0456f06066a87ba37e610f638b60489e14ef
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/genymotion/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/mobile/genymotion/default.nix b/pkgs/development/mobile/genymotion/default.nix
index f21c25a60f7c..d5f1b09a9468 100644
--- a/pkgs/development/mobile/genymotion/default.nix
+++ b/pkgs/development/mobile/genymotion/default.nix
@@ -1,4 +1,5 @@
 { stdenv, requireFile, makeWrapper, which, zlib, mesa_noglu, glib, xorg, libxkbcommon
+, xdg_utils
 # For glewinfo
 , libXmu, libXi, libXext }:
 
@@ -17,17 +18,24 @@ stdenv.mkDerivation rec {
     sha256 = "0j1dzry6wf6cw3yr318z81rmj79r6w5l6vpilm7m9h786jrgywa1";
   };
 
-  buildInputs = [ makeWrapper which ];
+  buildInputs = [ makeWrapper which xdg_utils ];
 
   unpackPhase = ''
+    mkdir -p phony-home $out/share/applications
+    export HOME=$TMP/phony-home
+
     mkdir ${name}
     echo "y" | sh $src -d ${name}
     sourceRoot=${name}
+
+    substitute phony-home/.local/share/applications/genymobile-genymotion.desktop \
+      $out/share/applications/genymobile-genymotion.desktop --replace "$TMP/${name}" "$out/libexec"
   '';
 
   installPhase = ''
     mkdir -p $out/bin $out/libexec
     mv genymotion $out/libexec/
+    ln -s $out/libexec/genymotion/{genymotion,player} $out/bin
   '';
 
   fixupPhase = ''
@@ -38,7 +46,7 @@ stdenv.mkDerivation rec {
 
     patchExecutable() {
       patchInterpreter "$1"
-      makeWrapper "$out/libexec/genymotion/$1" "$out/bin/$1" \
+      wrapProgram "$out/libexec/genymotion/$1" \
         --set "LD_LIBRARY_PATH" "${libPath}"
     }
 
