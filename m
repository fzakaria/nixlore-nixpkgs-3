From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] android-studio: fix GTK LaF
Date: Sun, 08 Apr 2018 01:04:08 +0000
Message-ID: <38586.patch.e7061b6f8618@nixpkgs.nixlore.dev>
In-Reply-To: <38586@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586/commits/e7061b6f8618832ae14021dfddadad25b6d85ad5
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #36887.

(cherry picked from commit d7470c1f1e401cd3265a511871dafef4f8cafad5)
---
 pkgs/applications/editors/android-studio/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 72794df5fdef..4c3ce82595c8 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -1,5 +1,4 @@
 { stdenv, callPackage, fetchurl, makeFontsConf, gnome2 }:
-
 let
   mkStudio = opts: callPackage (import ./common.nix opts) {
     fontsConf = makeFontsConf {
@@ -7,11 +6,6 @@ let
     };
     inherit (gnome2) GConf gnome_vfs;
   };
-  latestVersion = {
-    version = "3.2.0.8"; # "Android Studio 3.2 Canary 9"
-    build = "173.4688006";
-    sha256Hash = "13kln5s45qzdi54gca0bvdiwl2mi6lg8zgp7f36a24zbmvdmnslv";
-  };
 in rec {
   # Old alias
   preview = beta;
