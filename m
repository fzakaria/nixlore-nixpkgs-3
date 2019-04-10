From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] systems: remove android armv5te platform
Date: Wed, 10 Apr 2019 05:32:24 +0000
Message-ID: <59253.patch.ac491d2df736@nixpkgs.nixlore.dev>
In-Reply-To: <59253@nixpkgs.nixlore.dev>
References: <59253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59253/commits/ac491d2df7365b304b96a1f3606ae8ba1522ed7d
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this isn’t useful any more because the ndk we use no longer supports it.
---
 lib/systems/platforms.nix                            | 10 ----------
 pkgs/development/androidndk-pkgs/androidndk-pkgs.nix |  2 +-
 2 files changed, 1 insertion(+), 11 deletions(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 03bfce256103..92de30162666 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -253,16 +253,6 @@ rec {
     kernelTarget = "zImage";
   };
 
-  # https://developer.android.com/ndk/guides/abis#armeabi
-  armv5te-android = {
-    name = "armeabi";
-    gcc = {
-      arch = "armv5te";
-      float = "soft";
-      float-abi = "soft";
-    };
-  };
-
   # https://developer.android.com/ndk/guides/abis#v7a
   armv7a-android =  {
     name = "armeabi-v7a";
diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
index ab206158959d..fbd4fdf3d6bd 100644
--- a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
+++ b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
@@ -27,7 +27,7 @@ let
     "x86_64-unknown-linux-android" = {
       triple = "x86_64-linux-android";
       arch = "x86_64";
-      toolchain = "x86";
+      toolchain = "x86_64";
       gccVer = "4.9";
     };
     "armv7a-unknown-linux-androideabi" = {
