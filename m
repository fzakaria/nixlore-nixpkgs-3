From: "Cole Scott" <colescottsf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] Add macOS support
Date: Sun, 02 Apr 2017 22:23:18 +0000
Message-ID: <24578.patch.eb4736de63e4@nixpkgs.nixlore.dev>
In-Reply-To: <24578@nixpkgs.nixlore.dev>
References: <24578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24578/commits/eb4736de63e47fd3d64826b51f9776ab03c6e4f2
X-GitHub-Login: colescott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix | 1 -
 .../libraries/arm-frc-linux-gnueabi-eglibc/default.nix           | 1 -
 .../arm-frc-linux-gnueabi-linux-api-headers/default.nix          | 1 -
 .../tools/misc/arm-frc-linux-gnueabi-binutils/default.nix        | 1 -
 4 files changed, 4 deletions(-)

diff --git a/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
index 72164ef02a14..fa5370122671 100755
--- a/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
+++ b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
@@ -86,7 +86,6 @@ stdenv.mkDerivation rec {
     '';
     license = stdenv.lib.licenses.gpl2;
     maintainers = [ stdenv.lib.maintainers.colescott ];
-    platforms = stdenv.lib.platforms.linux;
 
     priority = 4;
   };
diff --git a/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix b/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
index 8adbef8f5764..aa41d9d4f70c 100755
--- a/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
+++ b/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
@@ -58,7 +58,6 @@ stdenv.mkDerivation rec {
     '';
     license = stdenv.lib.licenses.gpl2;
     maintainers = [ stdenv.lib.maintainers.colescott ];
-    platforms = stdenv.lib.platforms.linux;
 
     priority = 2;
   };
diff --git a/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix b/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
index fdf633396e84..54c65a571877 100755
--- a/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
+++ b/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation rec {
     '';
     license = stdenv.lib.licenses.gpl2;
     maintainers = [ stdenv.lib.maintainers.colescott ];
-    platforms = stdenv.lib.platforms.linux;
 
     priority = 1;
   };
diff --git a/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix b/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix
index e563512c4da9..7591717cb339 100755
--- a/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix
+++ b/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation rec {
     '';
     license = stdenv.lib.licenses.gpl2;
     maintainers = [ stdenv.lib.maintainers.colescott ];
-    platforms = stdenv.lib.platforms.linux;
 
     priority = 3;
   };
