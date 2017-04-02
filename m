From: "Cole Scott" <colescottsf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] Add message to tell when custom unpack phase starts
Date: Sun, 02 Apr 2017 22:23:21 +0000
Message-ID: <24578.patch.29058e223615@nixpkgs.nixlore.dev>
In-Reply-To: <24578@nixpkgs.nixlore.dev>
References: <24578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24578/commits/29058e223615cef4da31c35df2907d8fe1fa1364
X-GitHub-Login: colescott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/arm-frc-linux-gnueabi-eglibc/default.nix           | 1 +
 .../arm-frc-linux-gnueabi-linux-api-headers/default.nix          | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix b/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
index 0082d2bb5e36..d34ecbbf7ef8 100755
--- a/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
+++ b/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
   phases = [ "unpackPhase" "installPhase" ];
 
   unpackPhase = ''
+    echo "starting unpack phase..."
     for file in $srcs
     do
       if [[ $OSTYPE == "darwin"* ]]; then
diff --git a/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix b/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
index 76b293d39647..4d8d924ea2f6 100755
--- a/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
+++ b/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
   phases = [ "unpackPhase" "installPhase" ];
 
   unpackPhase = ''
+    echo "starting unpack phase..."
     if [[ $OSTYPE == "darwin"* ]]; then
       tar xf $src
     else 
