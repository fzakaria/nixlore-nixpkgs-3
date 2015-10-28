From: "Asko Soukka" <asko.soukka@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: wxmac: add needed inputs
Date: Wed, 28 Oct 2015 19:38:34 +0000
Message-ID: <10677.patch.375da42da0d4@nixpkgs.nixlore.dev>
In-Reply-To: <10677@nixpkgs.nixlore.dev>
References: <10677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10677/commits/375da42da0d4126a941f5eb2eb43b0627cce8e64
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wxmac/default.nix     | 16 ++++++++++++----
 .../os-specific/darwin/apple-sdk/impure-deps.nix |  6 ++++++
 pkgs/os-specific/darwin/cf-private/default.nix   |  2 ++
 pkgs/top-level/all-packages.nix                  |  5 ++++-
 4 files changed, 24 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/wxmac/default.nix b/pkgs/development/libraries/wxmac/default.nix
index 9734fd358ea2..4656149ee270 100644
--- a/pkgs/development/libraries/wxmac/default.nix
+++ b/pkgs/development/libraries/wxmac/default.nix
@@ -1,5 +1,6 @@
-{ stdenv, fetchurl, setfile, rez, derez,
-  expat, libiconv, libjpeg, libpng, libtiff, zlib
+{ stdenv, coreutils, fetchurl, setfile, rez, derez,
+  expat, libiconv, libjpeg, libpng, libtiff, zlib,
+  AGL, CF, Cocoa, Foundation, Kernel, QuickTime, cf-private, libobjc
 }:
 
 with stdenv.lib;
@@ -13,11 +14,18 @@ stdenv.mkDerivation rec {
     sha256 = "346879dc554f3ab8d6da2704f651ecb504a22e9d31c17ef5449b129ed711585d";
   };
 
-  patches = [ ./wx.patch ];
+  prePatch = ''
+    substituteInPlace configure --replace "-framework System" "-lSystem"
+    substituteInPlace configure --replace "/Developer/Tools/SetFile" "${coreutils}/bin/true"
+    substituteInPlace build/aclocal/bakefile.m4 --replace "/Developer/Tools/SetFile" "${coreutils}/bin/true"
+  '';
 
-  buildInputs = [ setfile rez derez expat libiconv libjpeg libpng libtiff zlib ];
+  patches = [ ./wx.patch ];
+  buildInputs = [ setfile rez derez expat libiconv libjpeg libpng libtiff zlib
+                  AGL Cocoa Foundation Kernel QuickTime cf-private libobjc ];
 
   configureFlags = [
+    "--with-macosx-version-min=10.7"
     "--enable-unicode"
     "--with-osx_cocoa"
     "--enable-std_string"
diff --git a/pkgs/os-specific/darwin/apple-sdk/impure-deps.nix b/pkgs/os-specific/darwin/apple-sdk/impure-deps.nix
index 13bc3fbb6909..e59c7a0a09c9 100644
--- a/pkgs/os-specific/darwin/apple-sdk/impure-deps.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/impure-deps.nix
@@ -1,9 +1,15 @@
 rec {
+  AGL = [
+    "/System/Library/Frameworks/AGL.framework"
+  ];
   CFNetwork = [
     "/System/Library/Frameworks/CFNetwork.framework"
     "/usr/lib/libsqlite3.dylib"
     "/usr/lib/libxml2.2.dylib"
   ];
+  Kernel = [
+    "/System/Library/Frameworks/Kernel.framework"
+  ];
   IOKit = [
     "/System/Library/Frameworks/IOKit.framework"
   ];
diff --git a/pkgs/os-specific/darwin/cf-private/default.nix b/pkgs/os-specific/darwin/cf-private/default.nix
index 17b2861a107b..c91a7dfadcfd 100644
--- a/pkgs/os-specific/darwin/cf-private/default.nix
+++ b/pkgs/os-specific/darwin/cf-private/default.nix
@@ -2,11 +2,13 @@
 
 let
   headers = [
+    "CFAvailability.h"
     "CFAttributedString.h"
     "CFFileDescriptor.h"
     "CFFileSecurity.h"
     "CFNotificationCenter.h"
     "CFStringTokenizer.h"
+    "CFURL.h"
     "CFURLEnumerator.h"
     "CoreFoundation.h"
   ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0dd77379fb1..8a2102e80efe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8528,7 +8528,10 @@ let
     withMesa = lib.elem system lib.platforms.mesaPlatforms;
   };
 
-  wxmac = callPackage ../development/libraries/wxmac { };
+  wxmac = callPackage ../development/libraries/wxmac {
+    inherit (darwin.apple_sdk.frameworks) AGL Cocoa Foundation Kernel QuickTime;
+    inherit (darwin) CF cf-private libobjc;
+  };
 
   wtk = callPackage ../development/libraries/wtk { };
 
