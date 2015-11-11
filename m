From: "Ambroz Bizjak" <ambrop7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc-arm-embedded: Update, add Mac support, drop old versions.
Date: Wed, 11 Nov 2015 20:06:00 +0000
Message-ID: <10976.patch.b4d57e1f923f@nixpkgs.nixlore.dev>
In-Reply-To: <10976@nixpkgs.nixlore.dev>
References: <10976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10976/commits/b4d57e1f923fd37c4ada0eedab36b0a1408d36db
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc-arm-embedded/default.nix    | 42 ++++++++++++-------
 pkgs/top-level/all-packages.nix               | 30 ++++++-------
 2 files changed, 43 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/compilers/gcc-arm-embedded/default.nix b/pkgs/development/compilers/gcc-arm-embedded/default.nix
index b6f6ac51ba2a..73de61281031 100644
--- a/pkgs/development/compilers/gcc-arm-embedded/default.nix
+++ b/pkgs/development/compilers/gcc-arm-embedded/default.nix
@@ -1,6 +1,16 @@
-{ stdenv, bzip2, patchelf, glibc, gcc, fetchurl, version, releaseType, sha256, ncurses }:
+{ stdenv, bzip2, patchelf, glibc, gcc, fetchurl, ncurses, binaries }:
 with stdenv.lib;
 let
+  binaryPlatform = {
+    i686-linux = "linux";
+    x86_64-darwin = "mac";
+  }.${stdenv.system};
+  
+  binary = binaries.${binaryPlatform};
+  version = binary.version;
+  releaseType = binary.releaseType;
+  sha256 = binary.sha256;
+  
   versionParts = splitString "-" version; # 4.7 2013q3 20130916
   majorVersion = elemAt versionParts 0; # 4.7
   yearQuarter = elemAt versionParts 1; # 2013q3
@@ -14,7 +24,7 @@ stdenv.mkDerivation {
   name = "gcc-arm-embedded-${version}";
 
   src = fetchurl {
-    url = "https://launchpad.net/gcc-arm-embedded/${majorVersion}/${subdirName}/+download/gcc-arm-none-eabi-${underscoreVersion}-linux.tar.bz2";
+    url = "https://launchpad.net/gcc-arm-embedded/${majorVersion}/${subdirName}/+download/gcc-arm-none-eabi-${underscoreVersion}-${binaryPlatform}.tar.bz2";
     sha256 = sha256;
   };
 
@@ -24,23 +34,25 @@ stdenv.mkDerivation {
   
   phases = "unpackPhase patchPhase installPhase";
   
-  installPhase = ''
-    mkdir -pv $out
-    cp -r ./* $out
-
-    for f in $(find $out); do
-      if [ -f "$f" ] && patchelf "$f" 2> /dev/null; then
-        patchelf --set-interpreter ${glibc}/lib/ld-linux.so.2 \
-                 --set-rpath $out/lib:${gcc}/lib:${ncurses}/lib \
-                 "$f" || true
-      fi
-    done
-  '';
+  installPhase =
+    ''
+      mkdir -pv $out
+      cp -r ./* $out
+    '' +
+    stdenv.lib.optionalString stdenv.isLinux ''
+      for f in $(find $out); do
+        if [ -f "$f" ] && patchelf "$f" 2> /dev/null; then
+          patchelf --set-interpreter ${glibc}/lib/ld-linux.so.2 \
+                  --set-rpath $out/lib:${gcc}/lib:${ncurses}/lib \
+                  "$f" || true
+        fi
+      done
+    '';
 
   meta = with stdenv.lib; {
     description = "Pre-built GNU toolchain from ARM Cortex-M & Cortex-R processors (Cortex-M0/M0+/M3/M4, Cortex-R4/R5/R7)";
     homepage = "https://launchpad.net/gcc-arm-embedded";
     license = licenses.gpl3;
-    platforms = platforms.linux;
+    platforms = ["i686-linux" "x86_64-darwin"];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9b6d6c1a819..b58bb3f8cf09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4019,20 +4019,22 @@ let
     gmp = gmp4;
   };
 
-  gcc-arm-embedded-4_7 = callPackage_i686 ../development/compilers/gcc-arm-embedded {
-    version = "4.7-2013q3-20130916";
-    releaseType = "update";
-    sha256 = "1bd9bi9q80xn2rpy0rn1vvj70rh15kb7dmah0qs4q2rv78fqj40d";
-  };
-  gcc-arm-embedded-4_8 = callPackage_i686 ../development/compilers/gcc-arm-embedded {
-    version = "4.8-2014q1-20140314";
-    releaseType = "update";
-    sha256 = "ce92859550819d4a3d1a6e2672ea64882b30afa2c08cf67fa8e1d93788c2c577";
-  };
-  gcc-arm-embedded-4_9 = callPackage_i686 ../development/compilers/gcc-arm-embedded {
-    version = "4.9-2015q1-20150306";
-    releaseType = "update";
-    sha256 = "c5e0025b065750bbd76b5357b4fc8606d88afbac9ff55b8a82927b4b96178154";
+  makeGccArmEmbedded = binaries:
+    (if stdenv.isDarwin then callPackage else callPackage_i686) ../development/compilers/gcc-arm-embedded {
+      inherit binaries;
+    };
+  
+  gcc-arm-embedded-4_9 = makeGccArmEmbedded {
+    linux = {
+      version = "4.9-2015q3-20150921";
+      releaseType = "update";
+      sha256 = "c50078bfbd29e6c15615900e746f4d0acde917338e55860b0f145f57387c12ab";
+    };
+    mac = {
+      version = "4.9-2015q3-20150921";
+      releaseType = "update";
+      sha256 = "a6353db31face60c2091c2c84c902fc4d566decd1aa04884cd822c383d13c9fa";
+    };
   };
   gcc-arm-embedded = gcc-arm-embedded-4_9;
 
