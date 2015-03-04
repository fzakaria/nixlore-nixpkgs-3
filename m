From: "Jeroen de Haas" <jeroen@farjmp.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Using stdenv.cc.cc instead of gccRaw = gcc.cc in arduino-core
Date: Wed, 04 Mar 2015 16:16:49 +0000
Message-ID: <6657.patch.04b03de2dada@nixpkgs.nixlore.dev>
In-Reply-To: <6657@nixpkgs.nixlore.dev>
References: <6657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6657/commits/04b03de2dada7b02462784815dd41eb0aa32ca51
X-GitHub-Login: dehaas-j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/arduino/arduino-core/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                   | 1 -
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/arduino/arduino-core/default.nix b/pkgs/development/arduino/arduino-core/default.nix
index 80c95ef2d7ec..4acd206df86a 100644
--- a/pkgs/development/arduino/arduino-core/default.nix
+++ b/pkgs/development/arduino/arduino-core/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, jdk, jre, ant, coreutils, gnugrep, file, libusb, unzip,
-  gccRaw, readline, zlib, ncurses, withGui ? false, gtk2 ? null
+  readline, zlib, ncurses, withGui ? false, gtk2 ? null
 }:
 
 assert withGui -> gtk2 != null;
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     zlib
     ncurses
     readline
-    gccRaw
+    stdenv.cc.cc
   ];
 
   installPhase = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aefcc974be81..2efc9ea27ad9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -520,7 +520,6 @@ let
     jdk = jdk;
     jre = jdk;
     withGui = false;
-    gccRaw = gcc.cc;
   };
 
   apitrace = callPackage ../applications/graphics/apitrace {};
