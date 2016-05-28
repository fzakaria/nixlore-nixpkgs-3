From: "Marc Scholten" <marc@pedigital.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmcrypt: Fixed missing nmedit on darwin
Date: Sat, 28 May 2016 12:43:03 +0000
Message-ID: <15775.patch.944cec76b0d3@nixpkgs.nixlore.dev>
In-Reply-To: <15775@nixpkgs.nixlore.dev>
References: <15775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15775/commits/944cec76b0d38a3b85e246bd57677e4ebe809adb
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libmcrypt/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libmcrypt/default.nix b/pkgs/development/libraries/libmcrypt/default.nix
index afa661617318..2ce11b998a1a 100644
--- a/pkgs/development/libraries/libmcrypt/default.nix
+++ b/pkgs/development/libraries/libmcrypt/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, disablePosixThreads ? false }:
+{ stdenv, fetchurl, darwin, disablePosixThreads ? false }:
 
 with stdenv.lib;
 
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     sha256 = "0gipgb939vy9m66d3k8il98rvvwczyaw2ixr8yn6icds9c3nrsz4";
   };
 
-  buildInputs = [];
+  buildInputs = optional stdenv.isDarwin darwin.cctools;
 
   configureFlags = optional disablePosixThreads
     [ "--disable-posix-threads" ];
@@ -19,5 +19,6 @@ stdenv.mkDerivation rec {
     description = "Replacement for the old crypt() package and crypt(1) command, with extensions";
     homepage = http://mcrypt.sourceforge.net;
     license = "GPL";
+    platforms = platforms.all;
   };
 }
