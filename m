From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] androidenv: use generated build tools packages with multiple versions
Date: Sun, 25 Mar 2018 22:43:00 +0000
Message-ID: <37805.patch.d496721696f5@nixpkgs.nixlore.dev>
In-Reply-To: <37805@nixpkgs.nixlore.dev>
References: <37805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37805/commits/d496721696f54c11830f6b6d321ef6c7cd82ef5f
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Android apps commonly depend on multiple and/or specific versions of
the android build tools. Add support for the buildToolsVersions
argument to androidenv, just like platformVersions, in order
to support this.
---
 .../mobile/androidenv/androidsdk.nix          | 11 +++--
 .../mobile/androidenv/build-tools.nix         | 18 +++-----
 .../development/mobile/androidenv/default.nix | 46 +++++++++++++++----
 3 files changed, 51 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/androidsdk.nix b/pkgs/development/mobile/androidenv/androidsdk.nix
index 344805b9eab1..fb63f2c51dbb 100644
--- a/pkgs/development/mobile/androidenv/androidsdk.nix
+++ b/pkgs/development/mobile/androidenv/androidsdk.nix
@@ -5,8 +5,9 @@
 , zlib, glxinfo, xkeyboardconfig
 , includeSources
 }:
-{ platformVersions, abiVersions, useGoogleAPIs, useExtraSupportLibs ? false
-, useGooglePlayServices ? false, useInstantApps ? false, useGoogleRepo ? false }:
+{ platformVersions, abiVersions, useGoogleAPIs, buildToolsVersions ? [ "latest" ]
+, useExtraSupportLibs ? false, useGooglePlayServices ? false, useInstantApps ? false
+, useGoogleRepo ? false }:
 
 let inherit (stdenv.lib) makeLibraryPath; in
 
@@ -126,7 +127,11 @@ stdenv.mkDerivation rec {
 
     cd ..
     ln -s ${platformTools}/platform-tools
-    ln -s ${buildTools}/build-tools
+    mkdir build-tools
+    ${stdenv.lib.concatMapStrings (buildToolsVersion: ''
+      ln -s ${builtins.getAttr ("buildTools_"+buildToolsVersion) buildTools}/build-tools/* build-tools/
+    '') buildToolsVersions
+    }
     ln -s ${support}/support
 
     # Symlink required Google API add-ons
diff --git a/pkgs/development/mobile/androidenv/build-tools.nix b/pkgs/development/mobile/androidenv/build-tools.nix
index c09fd6142703..00d441f5cfcc 100644
--- a/pkgs/development/mobile/androidenv/build-tools.nix
+++ b/pkgs/development/mobile/androidenv/build-tools.nix
@@ -1,18 +1,9 @@
 {stdenv, stdenv_32bit, fetchurl, unzip, zlib_32bit, ncurses_32bit, file, zlib, ncurses}:
+{version, src}:
 
 stdenv.mkDerivation rec {
-  version = "26.0.1";
+  inherit version src;
   name = "android-build-tools-r${version}";
-  src = if (stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux")
-    then fetchurl {
-      url = "https://dl.google.com/android/repository/build-tools_r${version}-linux.zip";
-      sha256 = "1sp0ir1d88ffw0gz78zlbvnxalz02fsaxwdcvjfynanylwjpyqf8";
-    }
-    else if stdenv.system == "x86_64-darwin" then fetchurl {
-      url = "https://dl.google.com/android/repository/build-tools_r${version}-macosx.zip";
-      sha256 = "1ns6c8361l18s3a5x0jc2m3qr06glsb6ak7csrrw6dkzlv8cj5dk";
-    }
-    else throw "System ${stdenv.system} not supported!";
 
   buildCommand = ''
     mkdir -p $out/build-tools
@@ -24,7 +15,10 @@ stdenv.mkDerivation rec {
       ''
         cd ${version}
 
-        ln -s ${ncurses.out}/lib/libncurses.so.5 `pwd`/lib64/libtinfo.so.5
+        if [ -e `pwd`/lib64 ]; then
+          ln -s ${ncurses.out}/lib/libncurses.so.5 `pwd`/lib64/libtinfo.so.5
+        fi
+        ln -s ${ncurses_32bit.out}/lib/libncurses.so.5 `pwd`/lib/libtinfo.so.5
 
         find . -type f -print0 | while IFS= read -r -d "" file
         do
diff --git a/pkgs/development/mobile/androidenv/default.nix b/pkgs/development/mobile/androidenv/default.nix
index 549e6ec9b65c..a20917ee2cc3 100644
--- a/pkgs/development/mobile/androidenv/default.nix
+++ b/pkgs/development/mobile/androidenv/default.nix
@@ -7,14 +7,6 @@ rec {
     inherit buildPackages pkgs;
   };
 
-  buildTools = import ./build-tools.nix {
-    inherit (pkgs) stdenv fetchurl unzip zlib file;
-    stdenv_32bit = pkgs_i686.stdenv;
-    zlib_32bit = pkgs_i686.zlib;
-    ncurses_32bit = pkgs_i686.ncurses5;
-    ncurses = pkgs.ncurses5;
-  };
-
   support = import ./support.nix {
     inherit (pkgs) stdenv fetchurl unzip;
   };
@@ -31,6 +23,26 @@ rec {
     }
     else throw "Platform: ${pkgs.stdenv.system} not supported!";
 
+  buildTools_all = let bt = if (pkgs.stdenv.system == "i686-linux" || pkgs.stdenv.system == "x86_64-linux")
+    then import ./build-tools-linux.nix {
+        inherit (pkgs) stdenv fetchurl unzip zlib file;
+        stdenv_32bit = pkgs_i686.stdenv;
+        zlib_32bit = pkgs_i686.zlib;
+        ncurses_32bit = pkgs_i686.ncurses5;
+        ncurses = pkgs.ncurses5;
+    }
+    else if pkgs.stdenv.system == "x86_64-darwin"
+    then import ./platforms-macosx.nix {
+      inherit (pkgs) stdenv fetchurl unzip zlib file;
+      stdenv_32bit = pkgs_i686.stdenv;
+      zlib_32bit = pkgs_i686.zlib;
+      ncurses_32bit = pkgs_i686.ncurses5;
+      ncurses = pkgs.ncurses5;
+    }
+    else throw "Platform: ${pkgs.stdenv.system} not supported!";
+      in bt // { buildTools_latest = bt.buildTools_26_0_1; };
+  buildTools = buildTools_all.buildTools_latest;
+
   sysimages = import ./sysimages.nix {
     inherit (pkgs) stdenv fetchurl unzip;
   };
@@ -48,7 +60,8 @@ rec {
     inherit (pkgs) zlib glxinfo freetype fontconfig glib gtk2 atk libGLU_combined file alsaLib jdk coreutils libpulseaudio dbus;
     inherit (pkgs.xorg) libX11 libXext libXrender libxcb libXau libXdmcp libXtst xkeyboardconfig;
 
-    inherit platformTools buildTools support platforms sysimages addons sources includeSources;
+    inherit platformTools support platforms sysimages addons sources includeSources;
+    buildTools = buildTools_all;
 
     stdenv_32bit = pkgs_i686.stdenv;
   };
@@ -109,30 +122,35 @@ rec {
 
   androidsdk_4_2 = androidsdk {
     platformVersions = [ "17" ];
+    buildToolsVersions = [ "17" ];
     abiVersions = [ "armeabi-v7a" ];
     useGoogleAPIs = true;
   };
 
   androidsdk_4_3 = androidsdk {
     platformVersions = [ "18" ];
+    buildToolsVersions = [ "18_1_1" ];
     abiVersions = [ "armeabi-v7a" "x86" ];
     useGoogleAPIs = true;
   };
 
   androidsdk_4_4 = androidsdk {
     platformVersions = [ "19" ];
+    buildToolsVersions = [ "19_1" ];
     abiVersions = [ "armeabi-v7a" "x86" ];
     useGoogleAPIs = true;
   };
 
   androidsdk_5_0_1 = androidsdk {
     platformVersions = [ "21" ];
+    buildToolsVersions = [ "21_1_2" ];
     abiVersions = [ "armeabi-v7a" "x86" ];
     useGoogleAPIs = true;
   };
 
   androidsdk_5_0_1_extras = androidsdk {
     platformVersions = [ "21" ];
+    buildToolsVersions = [ "21_1_2" ];
     abiVersions = [ "armeabi-v7a" "x86" ];
     useGoogleAPIs = true;
     useGoogleRepo = true;
@@ -142,12 +160,14 @@ rec {
 
   androidsdk_5_1_1 = androidsdk {
     platformVersions = [ "22" ];
+    buildToolsVersions = [ "22_0_1" ];
     abiVersions = [ "armeabi-v7a" "x86" "x86_64"];
     useGoogleAPIs = true;
   };
 
   androidsdk_5_1_1_extras = androidsdk {
     platformVersions = [ "22" ];
+    buildToolsVersions = [ "22_0_1" ];
     abiVersions = [ "armeabi-v7a" "x86" "x86_64"];
     useGoogleAPIs = true;
     useGoogleRepo = true;
@@ -157,12 +177,14 @@ rec {
 
   androidsdk_6_0 = androidsdk {
     platformVersions = [ "23" ];
+    buildToolsVersions = [ "23_0_3" ];
     abiVersions = [ "armeabi-v7a" "x86" "x86_64"];
     useGoogleAPIs = true;
   };
 
   androidsdk_6_0_extras = androidsdk {
     platformVersions = [ "23" ];
+    buildToolsVersions = [ "23_0_3" ];
     abiVersions = [ "armeabi-v7a" "x86" "x86_64"];
     useGoogleAPIs = true;
     useGoogleRepo = true;
@@ -173,12 +195,14 @@ rec {
 
   androidsdk_7_0 = androidsdk {
     platformVersions = [ "24" ];
+    buildToolsVersions = [ "24_0_3" ];
     abiVersions = [ "x86" "x86_64"];
     useGoogleAPIs = true;
   };
 
   androidsdk_7_0_extras = androidsdk {
     platformVersions = [ "24" ];
+    buildToolsVersions = [ "24_0_3" ];
     abiVersions = [ "x86" "x86_64"];
     useGoogleAPIs = true;
     useGoogleRepo = true;
@@ -189,12 +213,14 @@ rec {
 
   androidsdk_7_1_1 = androidsdk {
     platformVersions = [ "25" ];
+    buildToolsVersions = [ "25_0_3" ];
     abiVersions = [ "x86" "x86_64"];
     useGoogleAPIs = true;
   };
 
   androidsdk_7_1_1_extras = androidsdk {
     platformVersions = [ "25" ];
+    buildToolsVersions = [ "25_0_3" ];
     abiVersions = [ "x86" "x86_64"];
     useGoogleAPIs = true;
     useGoogleRepo = true;
@@ -205,12 +231,14 @@ rec {
 
   androidsdk_8_0 = androidsdk {
     platformVersions = [ "26" ];
+    buildToolsVersions = [ "26_0_1" ];
     abiVersions = [ "x86" "x86_64"];
     useGoogleAPIs = true;
   };
 
   androidsdk_8_0_extras = androidsdk {
     platformVersions = [ "26" ];
+    buildToolsVersions = [ "26_0_1" ];
     abiVersions = [ "x86" "x86_64"];
     useGoogleAPIs = true;
     useGoogleRepo = true;
