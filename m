From: =?utf-8?q?St=C3=A9phane_Jourdois?= <sjourdois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: acct: add apple_sdk.libs.utmp dep
Date: Wed, 11 Nov 2015 14:41:13 +0000
Message-ID: <10968.patch.f7d20c38a76d@nixpkgs.nixlore.dev>
In-Reply-To: <10968@nixpkgs.nixlore.dev>
References: <10968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10968/commits/f7d20c38a76d10ba6434ef9eaae7c6576b298803
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/acct/default.nix | 4 +++-
 pkgs/top-level/all-packages.nix    | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/acct/default.nix b/pkgs/tools/system/acct/default.nix
index c99d20d7953e..12c7fa2881ec 100644
--- a/pkgs/tools/system/acct/default.nix
+++ b/pkgs/tools/system/acct/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv }:
+{ fetchurl, stdenv, utmp }:
 
 stdenv.mkDerivation rec {
   name = "acct-6.6.2";
@@ -8,6 +8,8 @@ stdenv.mkDerivation rec {
     sha256 = "0081hzkcxw9aslpsakridj15m0wbnkdhm210fzbg021vi4pppm4f";
   };
 
+  buildInputs = stdenv.lib.optional stdenv.isDarwin utmp;
+
   doCheck = true;
 
   meta = with stdenv.lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7816c8b4539f..0e365a15901b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -477,7 +477,9 @@ let
 
   abduco = callPackage ../tools/misc/abduco { };
 
-  acct = callPackage ../tools/system/acct { };
+  acct = callPackage ../tools/system/acct {
+    inherit (darwin.apple_sdk.libs) utmp;
+  };
 
   acoustidFingerprinter = callPackage ../tools/audio/acoustid-fingerprinter {
     ffmpeg = ffmpeg_1;
