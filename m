From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] android-studio: 2.1.3 -> 2.2.3
Date: Sat, 10 Dec 2016 10:57:34 +0000
Message-ID: <21040.patch.382b8a3c138d@nixpkgs.nixlore.dev>
In-Reply-To: <21040@nixpkgs.nixlore.dev>
References: <21040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21040/commits/382b8a3c138db6de56c96323822ed13a66eec685
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/android-studio/default.nix         | 18 +++++++++++++++---
 pkgs/top-level/all-packages.nix                |  4 +++-
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 4e16ceedbbbe..112359d29943 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -10,9 +10,15 @@
 , gnutar
 , gzip
 , jdk
+, fontconfig
+, freetype
 , libpulseaudio
 , libX11
+, libXext
+, libXi
 , libXrandr
+, libXrender
+, libXtst
 , makeWrapper
 , pciutils
 , pkgsi686Linux
@@ -27,8 +33,8 @@
 
 let
 
-  version = "2.1.3.0";
-  build = "143.3101438";
+  version = "2.2.3.0";
+  build = "145.3537739";
 
   androidStudio = stdenv.mkDerivation {
     name = "android-studio";
@@ -75,11 +81,17 @@ let
         # For Android emulator
         libpulseaudio
         libX11
+        libXext
+        libXrender
+        libXtst
+        libXi
+        freetype
+        fontconfig
       ]}" --set QT_XKB_CONFIG_ROOT "${xkeyboard_config}/share/X11/xkb"
     '';
     src = fetchurl {
       url = "https://dl.google.com/dl/android/studio/ide-zips/${version}/android-studio-ide-${build}-linux.zip";
-      sha256 = "1xlz3ibqrm4ckw4lgbkzbxvpgg0y8hips9b54p4d15f34i0r8bvj";
+      sha256 = "10fmffkvvbnmgjxb4rq7rjwnn16jp5phw6div4n7hh2ad6spf8wq";
     };
   };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3804014a1dfe..790fcf463728 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12143,7 +12143,9 @@ in
   #     };
   #   };
   # }
-  android-studio = callPackage ../applications/editors/android-studio { };
+  android-studio = callPackage ../applications/editors/android-studio {
+      inherit (xorg) libX11 libXext libXi libXrandr libXrender libXtst;
+  };
 
   antimony = qt5.callPackage ../applications/graphics/antimony {};
 
