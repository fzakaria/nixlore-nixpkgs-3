From: "Cray Elliott" <MP2E@archlinux.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Android update, thanks to ewemoa for the android-ndk update
Date: Sun, 24 Aug 2014 09:36:42 +0000
Message-ID: <3752.patch.e3a3997482ce@nixpkgs.nixlore.dev>
In-Reply-To: <3752@nixpkgs.nixlore.dev>
References: <3752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3752/commits/e3a3997482ceae3eebd6821628bb839c93d2d16d
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/addons.nix |   5 +-
 .../mobile/androidenv/androidndk.nix          | 104 ++++++++++++++----
 .../mobile/androidenv/androidsdk.nix          |  26 +----
 .../mobile/androidenv/build-tools.nix         |  10 +-
 .../development/mobile/androidenv/default.nix |  10 +-
 .../mobile/androidenv/platform-tools.nix      |  10 +-
 .../mobile/androidenv/platforms-linux.nix     |   5 +-
 .../development/mobile/androidenv/support.nix |   8 +-
 .../mobile/androidenv/sysimages.nix           |   4 +-
 pkgs/top-level/all-packages.nix               |   2 +-
 10 files changed, 116 insertions(+), 68 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/addons.nix b/pkgs/development/mobile/androidenv/addons.nix
index 8aacde4eee7b..1d3f8874605f 100644
--- a/pkgs/development/mobile/androidenv/addons.nix
+++ b/pkgs/development/mobile/androidenv/addons.nix
@@ -209,8 +209,8 @@ in
   google_apis_19 = buildGoogleApis {
     name = "google_apis-19";
       src = fetchurl {
-        url = https://dl-ssl.google.com/android/repository/google_apis-19_r01.zip;
-        sha1 = "6c530a8318446e4da1e3ab7d2abd154bc493bc5a";
+        url = https://dl-ssl.google.com/android/repository/google_apis-19_r06.zip;
+        sha1 = "b91fced8b348df7fb505a687084ec16d03ad9b1c";
       };
       meta = {
         description = "Android + Google APIs";
@@ -219,4 +219,3 @@ in
     };
     
 }
-  
\ No newline at end of file
diff --git a/pkgs/development/mobile/androidenv/androidndk.nix b/pkgs/development/mobile/androidenv/androidndk.nix
index cbcff8178e32..95cb22966314 100644
--- a/pkgs/development/mobile/androidenv/androidndk.nix
+++ b/pkgs/development/mobile/androidenv/androidndk.nix
@@ -1,31 +1,91 @@
-{ stdenv, fetchurl, zlib, ncurses
+{ stdenv, fetchurl, lib, zlib, ncurses, makeWrapper
+, coreutils, file, findutils, gawk, gnugrep, gnused, jdk, which
+# XXX: some of the following might be necessary too
+#, binutils, curl, gcc-wrapper, gnumake, gnutar, openssh, pbzip2, perl, procps
+#, unzip, wget, zip
+, platformTools
 }:
 
+let
+
+  version = "r10";
+  _name = "android-ndk-${version}";
+  #
+  _binPath = "$out/bin";
+  _pkgPath = "$out/libexec/${_name}";
+  #
+  _sedScript1 =
+    "'s|^PROGDIR=`dirname $0`|PROGDIR=`dirname $(readlink -f $(which $0))`|'";
+  _sedScript2 =
+    "'s|^MYNDKDIR=`dirname $0`|MYNDKDIR=`dirname $(readlink -f $(which $0))`|'";
+  #
+  _runtimeDeps = [
+    coreutils
+    file
+    findutils
+    gawk
+    gnugrep
+    gnused
+    jdk
+    which
+    platformTools
+  ];
+  _runtimePaths = (lib.concatStringsSep "/bin:" _runtimeDeps) + "/platform-tools";
+
+in
+
 stdenv.mkDerivation rec {
-  name = "android-ndk-r9d";
-
-  src = if stdenv.system == "i686-linux"
-    then fetchurl {
-      url = "http://dl.google.com/android/ndk/${name}-linux-x86.tar.bz2";
-      md5 = "6c1d7d99f55f0c17ecbcf81ba0eb201f";
-    }
-    else if stdenv.system == "x86_64-linux" then fetchurl {
-      url = "http://dl.google.com/android/ndk/${name}-linux-x86_64.tar.bz2";
-      md5 = "c7c775ab3342965408d20fd18e71aa45";
-    }
-    else throw "platform not ${stdenv.system} supported!";
-
-  phases = "installPhase";
-
-  installPhase = ''
+  name = "${_name}";
+
+  src =
+    if stdenv.system == "i686-linux" then fetchurl {
+      url = "https://dl.google.com/android/ndk/" +
+            "android-ndk32-${version}-linux-x86.tar.bz2";
+      sha256 =
+        "7480eea8fe699cfc6a3fcfca9debe8d7e2cd6ef00e31e12b91dead49fcb782b4";
+    } else if stdenv.system == "x86_64-linux" then fetchurl {
+      url = "https://dl.google.com/android/ndk/" +
+            "android-ndk64-${version}-linux-x86_64.tar.bz2";
+      sha256 =
+        "b99bbc74973d0b2c17df22bc0ba9e61704d6f631deb036885fce05964d9ec921";
+    } else throw "platform not ${stdenv.system} supported!";
+
+  phases = "buildPhase";
+
+  buildInputs = [ which makeWrapper ];
+
+  buildCommand = ''
     set -x
-    mkdir -pv $out
+    ensureDir $out/libexec
+    cd $out/libexec
     tar xf $src
-    mv */* $out
-    find $out \( \
+    cd ${_pkgPath}
+    # time to massage...
+    # XXX: androidsdk.nix may have hints for appropriate patchelf-ing
+    find \( \
         \( -type f -a -name "*.so*" \) -o \
-        \( -type f -a -perm +0100 \) \
+        \( -type f -a -perm /0100 \) \
         \) -exec patchelf --set-interpreter ${stdenv.gcc.libc}/lib/ld-*so.? \
-        --set-rpath ${zlib}/lib:${ncurses}/lib {} \;
+                          --set-rpath ${zlib}/lib:${ncurses}/lib {} \;
+    # fix ineffective PROGDIR / MYNDKDIR determination
+    for i in ndk-build ndk-gdb ndk-gdb-py
+    do
+        sed -i -e ${_sedScript1} $i
+    done
+    sed -i -e ${_sedScript2} ndk-which
+    # a bash script
+    patchShebangs ndk-which
+    # make some executables available in PATH
+    ensureDir ${_binPath}
+    for i in \
+        ndk-build ndk-depends ndk-gdb ndk-gdb-py ndk-gdb.py ndk-stack ndk-which
+    do
+        ln -sf ${_pkgPath}/$i ${_binPath}/$i
+    done
+    # wrap
+    for i in ndk-build ndk-gdb ndk-gdb-py ndk-which
+    do
+        wrapProgram "${_binPath}/$i" --prefix PATH : "${_runtimePaths}"
+    done
   '';
 }
diff --git a/pkgs/development/mobile/androidenv/androidsdk.nix b/pkgs/development/mobile/androidenv/androidsdk.nix
index 3c9327f1c594..a117de4d1f34 100644
--- a/pkgs/development/mobile/androidenv/androidsdk.nix
+++ b/pkgs/development/mobile/androidenv/androidsdk.nix
@@ -9,16 +9,16 @@
 
 stdenv.mkDerivation rec {
   name = "android-sdk-${version}";
-  version = "22.6.2";
+  version = "23.0.2";
   
   src = if (stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux")
     then fetchurl {
       url = "http://dl.google.com/android/android-sdk_r${version}-linux.tgz";
-      md5 = "ff1541418a44d894bedc5cef10622220";
+      md5 = "94a8c62086a7398cc0e73e1c8e65f71e";
     }
     else if stdenv.system == "x86_64-darwin" then fetchurl {
       url = "http://dl.google.com/android/android-sdk_r${version}-macosx.zip";
-      md5 = "2a319c862dd1dcf450bfe2a6b3d9c608";
+      md5 = "322787b0e6c629d926c28690c79ac0d8";
     }
     else throw "platform not ${stdenv.system} supported!";
   
@@ -33,30 +33,12 @@ stdenv.mkDerivation rec {
     ''
       # There are a number of native binaries. We must patch them to let them find the interpreter and libstdc++
     
-      for i in dmtracedump emulator emulator-arm emulator-mips emulator-x86 hprof-conv mksdcard sqlite3
+      for i in emulator* mksdcard
       do
           patchelf --set-interpreter ${stdenv_32bit.gcc.libc}/lib/ld-linux.so.2 $i
           patchelf --set-rpath ${stdenv_32bit.gcc.gcc}/lib $i
       done
     
-      ${stdenv.lib.optionalString (stdenv.system == "x86_64-linux") ''
-        # We must also patch the 64-bit emulator instances, if needed
-        
-        for i in emulator64-arm emulator64-mips emulator64-x86
-        do
-            patchelf --set-interpreter ${stdenv.gcc.libc}/lib/ld-linux-x86-64.so.2 $i
-            patchelf --set-rpath ${stdenv.gcc.gcc}/lib64 $i
-        done
-      ''}
-      
-      # These tools also need zlib in addition to libstdc++
-    
-      for i in etc1tool zipalign
-      do
-          patchelf --set-interpreter ${stdenv_32bit.gcc.libc}/lib/ld-linux.so.2 $i
-          patchelf --set-rpath ${stdenv_32bit.gcc.gcc}/lib:${zlib_32bit}/lib $i
-      done
-    
       # The android script has a hardcoded reference to /bin/ls that must be patched
       sed -i -e "s|/bin/ls|ls|" android
       
diff --git a/pkgs/development/mobile/androidenv/build-tools.nix b/pkgs/development/mobile/androidenv/build-tools.nix
index 58bf35493618..bd07682a47ec 100644
--- a/pkgs/development/mobile/androidenv/build-tools.nix
+++ b/pkgs/development/mobile/androidenv/build-tools.nix
@@ -1,15 +1,15 @@
 {stdenv, stdenv_32bit, fetchurl, unzip, zlib_32bit}:
 
 stdenv.mkDerivation {
-  name = "android-build-tools-r18.1.0";
+  name = "android-build-tools-r20";
   src = if (stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux")
     then fetchurl {
-      url = https://dl-ssl.google.com/android/repository/build-tools_r18.1-linux.zip;
-      sha1 = "f314a0599e51397f0886fe888b50dd98f2f050d8";
+      url = https://dl-ssl.google.com/android/repository/build-tools_r20-linux.zip;
+      sha1 = "b688905526a5584d1327a662d871a635ff502758";
     }
     else if stdenv.system == "x86_64-darwin" then fetchurl {
-      url = https://dl-ssl.google.com/android/repository/build-tools_r18.1-macosx.zip;
-      sha1 = "16ddb299b8b43063e5bb3387ec17147c5053dfd8";
+      url = https://dl-ssl.google.com/android/repository/build-tools_r20-macosx.zip;
+      sha1 = "1240f629411c108a714c4ddd756937c7fab93f83";
     }
     else throw "System ${stdenv.system} not supported!";
   
diff --git a/pkgs/development/mobile/androidenv/default.nix b/pkgs/development/mobile/androidenv/default.nix
index 422c1516f2d0..dd3c7093c6c5 100644
--- a/pkgs/development/mobile/androidenv/default.nix
+++ b/pkgs/development/mobile/androidenv/default.nix
@@ -94,8 +94,16 @@ rec {
     useGoogleAPIs = true;
   };
 
+  androidsdk_4_4 = androidsdk {
+    platformVersions = [ "19" ];
+    abiVersions = [ "armeabi-v7a" "x86" ];
+    useGoogleAPIs = true;
+  };
+
   androidndk = import ./androidndk.nix {
-    inherit (pkgs) stdenv fetchurl zlib ncurses;
+    inherit (pkgs) stdenv fetchurl lib zlib ncurses makeWrapper;
+    inherit (pkgs) coreutils file findutils gawk gnugrep gnused jdk which;
+    inherit platformTools;
   };
   
   buildApp = import ./build-app.nix {
diff --git a/pkgs/development/mobile/androidenv/platform-tools.nix b/pkgs/development/mobile/androidenv/platform-tools.nix
index a7a2661bd376..e2ce826b8dde 100644
--- a/pkgs/development/mobile/androidenv/platform-tools.nix
+++ b/pkgs/development/mobile/androidenv/platform-tools.nix
@@ -1,15 +1,15 @@
 {stdenv, stdenv_32bit, fetchurl, unzip}:
 
 stdenv.mkDerivation {
-  name = "android-platform-tools-r19";
+  name = "android-platform-tools-r20";
   src = if (stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux")
     then fetchurl {
-      url = https://dl-ssl.google.com/android/repository/platform-tools_r19-linux.zip;
-      sha1 = "66ee37daf8a2a8f1aa8939ccd4093658e30aa49b";
+      url = https://dl-ssl.google.com/android/repository/platform-tools_r20-linux.zip;
+      sha256 = "e596fb0950c1bdea3a47ee115b37f09a6fad128d70303e99cb70f3de65803033";
     }
     else if stdenv.system == "x86_64-darwin" then fetchurl {
-      url = https://dl-ssl.google.com/android/repository/platform-tools_r19-macosx.zip;
-      sha1 = "69af30f488163dfc3da8cef1bb6cc7e8a6df5681";
+      url = https://dl-ssl.google.com/android/repository/platform-tools_r20-macosx.zip;
+      sha256 = "e57fd892cb8cda86a7fc506e14b462d4c244da31b399c0e663e095e9fd433b80";
     }
     else throw "System ${stdenv.system} not supported!";
   
diff --git a/pkgs/development/mobile/androidenv/platforms-linux.nix b/pkgs/development/mobile/androidenv/platforms-linux.nix
index f9f5a2d50f4f..735fe6720d87 100644
--- a/pkgs/development/mobile/androidenv/platforms-linux.nix
+++ b/pkgs/development/mobile/androidenv/platforms-linux.nix
@@ -221,8 +221,8 @@ in
   platform_19 = buildPlatform {
     name = "android-platform-4.4";
     src = fetchurl {
-      url = https://dl-ssl.google.com/android/repository/android-19_r01.zip;
-      sha1 = "96281811998272dce46e8285d15fce444a3d5a96";
+      url = https://dl-ssl.google.com/android/repository/android-19_r03.zip;
+      sha1 = "5f33d8fd36a384fe2b170035e04a29c274a9ef95";
     };
     meta = {
       description = "Android SDK Platform 4.4";
@@ -231,4 +231,3 @@ in
   };
     
 }
-  
\ No newline at end of file
diff --git a/pkgs/development/mobile/androidenv/support.nix b/pkgs/development/mobile/androidenv/support.nix
index ca1988527e2c..cb9812acd254 100644
--- a/pkgs/development/mobile/androidenv/support.nix
+++ b/pkgs/development/mobile/androidenv/support.nix
@@ -1,10 +1,10 @@
 {stdenv, fetchurl, unzip}:
 
 stdenv.mkDerivation {
-  name = "android-support-r18";
+  name = "android-support-r20";
   src = fetchurl {
-    url = https://dl-ssl.google.com/android/repository/support_r18.zip;
-    sha1 = "bd67b4b8a6bac629f24c8aea75c3619a26d9a568";
+    url = https://dl-ssl.google.com/android/repository/support_r20.zip;
+    sha1 = "719c260dc3eb950712988f987daaf91afa9e36af";
   };
   
   buildCommand = ''
@@ -14,4 +14,4 @@ stdenv.mkDerivation {
   '';
   
   buildInputs = [ unzip ];
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/mobile/androidenv/sysimages.nix b/pkgs/development/mobile/androidenv/sysimages.nix
index bbbf3a4fc687..525b29c6fb7a 100644
--- a/pkgs/development/mobile/androidenv/sysimages.nix
+++ b/pkgs/development/mobile/androidenv/sysimages.nix
@@ -56,8 +56,8 @@ in
   sysimg_armeabi-v7a_19 = buildSystemImage {
     name = "armeabi-v7a-19";
     src = fetchurl {
-      url = https://dl-ssl.google.com/android/repository/sysimg_armv7a-19_r01.zip;
-      sha1 = "12dd1187dfd953b1ffcef5067d94578590f9e600";
+      url = https://dl-ssl.google.com/android/repository/sysimg_armv7a-19_r02.zip;
+      sha1 = "e0d375397e28e3d5d9577a00132463a4696248e5";
     };
   };
     
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f05d5240744..9eb07c6ae277 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -528,7 +528,7 @@ let
     pkgs_i686 = pkgsi686Linux;
   };
 
-  inherit (androidenv) androidsdk_4_1;
+  inherit (androidenv) androidsdk_4_4 androidndk;
 
   aria2 = callPackage ../tools/networking/aria2 { };
   aria = aria2;
