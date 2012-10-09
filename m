From: "Song Wenwu" <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] clean
Date: Tue, 09 Oct 2012 10:13:54 +0000
Message-ID: <142.patch.0c18732d120a@nixpkgs.nixlore.dev>
In-Reply-To: <142@nixpkgs.nixlore.dev>
References: <142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142/commits/0c18732d120a444bd7e46e187245b1879e6153c4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/sxiv/default.nix | 2 +-
 pkgs/misc/emulators/retroarch/default.nix   | 1 +
 pkgs/top-level/all-packages.nix             | 1 -
 3 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/sxiv/default.nix b/pkgs/applications/graphics/sxiv/default.nix
index c15f1119995c..106213e15488 100644
--- a/pkgs/applications/graphics/sxiv/default.nix
+++ b/pkgs/applications/graphics/sxiv/default.nix
@@ -17,6 +17,6 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://github.com/muennich/sxiv";
     description = "Simple (or small or suckless) X Image Viewer";
-    licences = "GPL2";
+    license = "GPLv2";
   };
 }
diff --git a/pkgs/misc/emulators/retroarch/default.nix b/pkgs/misc/emulators/retroarch/default.nix
index d29e1bed65ab..b877e47030e6 100644
--- a/pkgs/misc/emulators/retroarch/default.nix
+++ b/pkgs/misc/emulators/retroarch/default.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = {
+    homepage = "http://themaister.net/retroarch.html";
     description = "A multi-system emulator for Linux, Windows, Mac OS X and *BSD";
     license = "GPLv3+";
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14747e507907..7f2b31e71064 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1523,7 +1523,6 @@ let
 
   sitecopy = callPackage ../tools/networking/sitecopy { };
 
-
   privoxy = callPackage ../tools/networking/privoxy {
     autoconf = autoconf213;
   };
