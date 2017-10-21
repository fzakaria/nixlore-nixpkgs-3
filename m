From: "Peter Romfeld" <peter.romfeld.hk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add Darwin support
Date: Sat, 21 Oct 2017 05:53:01 +0000
Message-ID: <30635.patch.6bbf7d9b1a86@nixpkgs.nixlore.dev>
In-Reply-To: <30635@nixpkgs.nixlore.dev>
References: <30635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30635/commits/6bbf7d9b1a863c6dd6f3d4efbbd164922a6eaaf2
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/androidndk.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/androidndk.nix b/pkgs/development/mobile/androidenv/androidndk.nix
index 8ef58471d6a0..6480bc9345eb 100644
--- a/pkgs/development/mobile/androidenv/androidndk.nix
+++ b/pkgs/development/mobile/androidenv/androidndk.nix
@@ -3,8 +3,6 @@
 , platformTools
 }:
 
-assert stdenv.isLinux;
-
 stdenv.mkDerivation rec {
   name = "android-ndk-r10e";
 
@@ -17,6 +15,14 @@ stdenv.mkDerivation rec {
       url = "http://dl.google.com/android/ndk/${name}-linux-x86_64.bin";
       sha256 = "0nhxixd0mq4ib176ya0hclnlbmhm8f2lab6i611kiwbzyqinfb8h";
     }
+    else if stdenv.system == "i686-darwin" then fetchurl {
+      url = "http://dl.google.com/android/ndk/${name}-darwin-x86.bin";
+      sha256 = "0kh8bmfcwq7lf6xiwlacwx7wf2mqg7ax7jaq28gi0qvgc2g3133j";
+    }
+    else if stdenv.system == "x86_64-darwin" then fetchurl {
+      url = "http://dl.google.com/android/ndk/${name}-darwin-x86_64.bin";
+      sha256 = "0kh8bmfcwq7lf6xiwlacwx7wf2mqg7ax7jaq28gi0qvgc2g3133j";
+    }
     else throw "platform ${stdenv.system} not supported!";
 
   phases = "buildPhase";
@@ -78,8 +84,8 @@ stdenv.mkDerivation rec {
     done
   '';
 
-    meta = {
-        platforms = stdenv.lib.platforms.linux;
+    meta = with stdenv.lib; {
+        platforms = with platforms; linux ++ darwin;
         hydraPlatforms = [];
     };
 }
