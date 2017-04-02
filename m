From: "Cole Scott" <colescottsf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] Fix unpack phase for OSX systems
Date: Sun, 02 Apr 2017 22:23:20 +0000
Message-ID: <24578.patch.8eaf3dc96f94@nixpkgs.nixlore.dev>
In-Reply-To: <24578@nixpkgs.nixlore.dev>
References: <24578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24578/commits/8eaf3dc96f941fdcd8d344090a308ebcc6ee0f68
X-GitHub-Login: colescott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../arm-frc-linux-gnueabi-eglibc/default.nix          | 11 +++++++++--
 .../default.nix                                       |  6 +++---
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix b/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
index aa41d9d4f70c..0082d2bb5e36 100755
--- a/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
+++ b/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
@@ -35,9 +35,16 @@ stdenv.mkDerivation rec {
 
   phases = [ "unpackPhase" "installPhase" ];
 
-  unpackCmd = ''
-      ar x $curSrc
+  unpackPhase = ''
+    for file in $srcs
+    do
+      if [[ $OSTYPE == "darwin"* ]]; then
+        tar xf $file
+      else
+        ar x $file
+      fi
       tar xf data.tar.gz
+    done
   '';
 
   installPhase = ''
diff --git a/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix b/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
index dbb37db24eb6..76b293d39647 100755
--- a/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
+++ b/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
@@ -17,11 +17,11 @@ stdenv.mkDerivation rec {
 
   phases = [ "unpackPhase" "installPhase" ];
 
-  unpackCmd = ''
+  unpackPhase = ''
     if [[ $OSTYPE == "darwin"* ]]; then
-        tar xf $curSrc
+      tar xf $src
     else 
-        ar x $curSrc
+      ar x $src
     fi
     tar xf data.tar.gz
   '';
