From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:55:07 +0000
Message-ID: <8881.patch.94e7d8b28b89@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/94e7d8b28b897c97b565b4ab3c88c3faec529b3e
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/googleearth/default.nix | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/misc/googleearth/default.nix b/pkgs/applications/misc/googleearth/default.nix
index 1e6caa93b2d3..fd1782bae1e5 100644
--- a/pkgs/applications/misc/googleearth/default.nix
+++ b/pkgs/applications/misc/googleearth/default.nix
@@ -17,38 +17,38 @@ stdenv.mkDerivation {
     glibc
     glib
     stdenv.cc.cc
-    libSM 
-    libICE 
-    libXi 
+    libSM
+    libICE
+    libXi
     libXv
     mesa
-    libXrender 
-    libXrandr 
-    libXfixes 
-    libXcursor 
-    libXinerama 
-    freetype 
-    libXext 
-    libX11 
+    libXrender
+    libXrandr
+    libXfixes
+    libXcursor
+    libXinerama
+    freetype
+    libXext
+    libX11
     qt4
     zlib
     fontconfig
   ];
 
   phases = "unpackPhase installPhase";
-  
+
   unpackPhase = ''
     bash $src --noexec --target unpacked
     cd unpacked
   '';
-  
+
   installPhase =''
     mkdir -p $out/{opt/googleearth/,bin};
     tar xf googleearth-data.tar -C $out/opt/googleearth
     tar xf googleearth-linux-x86.tar -C $out/opt/googleearth
     cp bin/googleearth $out/opt/googleearth
     cat > $out/bin/googleearth << EOF
-    #!/bin/sh
+    #! ${stdenv.shell}
     export GOOGLEEARTH_DATA_PATH=$out/opt/googleearth
     exec $out/opt/googleearth/googleearth
     EOF
@@ -58,7 +58,7 @@ stdenv.mkDerivation {
     for i in $nativeBuildInputs; do
       fullPath=$fullPath:$i/lib
     done
-          
+
     patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
       --set-rpath $fullPath \
       $out/opt/googleearth/googleearth-bin
