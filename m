From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:54:55 +0000
Message-ID: <8881.patch.af596e241ec3@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/af596e241ec3e4b14217b5eeb478e2a68cd7f66b
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/dart/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
index dd0d0e94482c..d1465a3afaf0 100644
--- a/pkgs/development/interpreters/dart/default.nix
+++ b/pkgs/development/interpreters/dart/default.nix
@@ -1,10 +1,10 @@
 { stdenv, fetchurl }:
- 
+
 assert stdenv.system == "x86_64-linux" || stdenv.system == "i686-linux";
 
 stdenv.mkDerivation {
   name = "dart-0.4";
- 
+
   installPhase = ''
     mkdir -p $out
     cp -R * $out/
@@ -12,15 +12,15 @@ stdenv.mkDerivation {
     patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
              --set-rpath $libPath \
              $out/bin/dart
-    
+
     # Hack around weird dart2js resolving bug
     mv $out/bin/dart2js $out/bin/.dart2js
-    echo "#!/bin/sh" > $out/bin/dart2js
+    echo "#! ${stdenv.shell}" > $out/bin/dart2js
     echo "$out/bin/.dart2js \$*" >> $out/bin/dart2js
     chmod +x $out/bin/dart2js
   '';
-  
-  
+
+
   src =
     if stdenv.system == "x86_64-linux" then
       fetchurl {
@@ -32,8 +32,8 @@ stdenv.mkDerivation {
         url = http://download.zef.s3.amazonaws.com/dartsdk-m4-linux-32.tar.gz;
         sha256 = "00935c4vxfj2h3x354g75qdazswwissbwc7kj5k05l1m3lizikf6";
       };
- 
+
   libPath = stdenv.lib.makeLibraryPath [ stdenv.cc.cc ];
- 
+
   dontStrip = true;
 }
