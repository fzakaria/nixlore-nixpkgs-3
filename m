From: "Scott Hamilton" <sgn.hamilton@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Removed default argument values, priority and timeout
Date: Sat, 16 May 2020 10:19:01 +0000
Message-ID: <87935.patch.36dd31501ab2@nixpkgs.nixlore.dev>
In-Reply-To: <87935@nixpkgs.nixlore.dev>
References: <87935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87935/commits/36dd31501ab2822a8eaede1c17d960e650aee36a
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/otpgen/default.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
index 9517f4ec14f4..828c717a9909 100644
--- a/pkgs/tools/security/otpgen/default.nix
+++ b/pkgs/tools/security/otpgen/default.nix
@@ -1,14 +1,14 @@
 { 
-  pkgs ? import <nixpkgs> {}
-  , lib ? pkgs.lib
-  , stdenv ? pkgs.stdenv
-  , makeWrapper ? pkgs.makeWrapper
-  , fetchFromGitHub ? pkgs.fetchFromGitHub
-  , fakeSha256 ? pkgs.lib.fakeSha256
-  , cmake ? pkgs.cmake
-  , pkg-config ? pkgs.pkg-config
-  , cryptopp ? pkgs.cryptopp
-  , qtbase ? pkgs.qt5.qtbase
+  pkgs
+  , lib
+  , stdenv
+  , makeWrapper
+  , fetchFromGitHub
+  , fakeSha256
+  , cmake
+  , pkg-config
+  , cryptopp
+  , qtbase
 }:
 
 stdenv.mkDerivation {
@@ -20,8 +20,6 @@ stdenv.mkDerivation {
     license = lib.licenses.mit;
     homepage = "https://github.com/magiruuvelvet/OTPGen";
     maintainers = with lib.maintainers; [ shamilton ];
-    priority = "10";
-    timeout = 3600;
     platforms = stdenv.lib.platforms.linux;
   };
 
