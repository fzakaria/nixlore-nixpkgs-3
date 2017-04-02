From: "Cole Scott" <colescottsf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] Fix ar bin being different on OSX
Date: Sun, 02 Apr 2017 22:23:22 +0000
Message-ID: <24578.patch.c55546ac73c5@nixpkgs.nixlore.dev>
In-Reply-To: <24578@nixpkgs.nixlore.dev>
References: <24578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24578/commits/c55546ac73c58b6a3a8b34e2b9de0eb76c9c727b
X-GitHub-Login: colescott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/arm-frc-linux-gnueabi-eglibc/default.nix | 10 ++++------
 .../default.nix                                        | 10 ++++------
 2 files changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix b/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
index d34ecbbf7ef8..92398fce7c4b 100755
--- a/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
+++ b/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, arm-frc-linux-gnueabi-linux-api-headers}:
+{stdenv, fetchurl, binutils, arm-frc-linux-gnueabi-linux-api-headers}:
 
 let
   _target = "arm-frc-linux-gnueabi";
@@ -35,15 +35,13 @@ stdenv.mkDerivation rec {
 
   phases = [ "unpackPhase" "installPhase" ];
 
+  buildInputs = [ binutils ];
+
   unpackPhase = ''
     echo "starting unpack phase..."
     for file in $srcs
     do
-      if [[ $OSTYPE == "darwin"* ]]; then
-        tar xf $file
-      else
-        ar x $file
-      fi
+      ${binutils}/bin/ar x $file
       tar xf data.tar.gz
     done
   '';
diff --git a/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix b/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
index 4d8d924ea2f6..f06da677303c 100755
--- a/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
+++ b/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl}:
+{stdenv, fetchurl, binutils}:
 
 let
   _target = "arm-frc-linux-gnueabi";
@@ -17,13 +17,11 @@ stdenv.mkDerivation rec {
 
   phases = [ "unpackPhase" "installPhase" ];
 
+  buildInputs = [ binutils ];
+
   unpackPhase = ''
     echo "starting unpack phase..."
-    if [[ $OSTYPE == "darwin"* ]]; then
-      tar xf $src
-    else 
-      ar x $src
-    fi
+    ${binutils}/bin/ar x $src
     tar xf data.tar.gz
   '';
 
