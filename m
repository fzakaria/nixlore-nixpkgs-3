From: =?utf-8?q?St=C3=A9phane_Jourdois?= <sjourdois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: check: add missing CoreServices dep
Date: Tue, 10 Nov 2015 21:14:33 +0000
Message-ID: <10947.patch.ea5a227993b0@nixpkgs.nixlore.dev>
In-Reply-To: <10947@nixpkgs.nixlore.dev>
References: <10947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10947/commits/ea5a227993b01c849744473c6786c7b889ad22d0
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/check/default.nix | 6 +++++-
 pkgs/top-level/all-packages.nix              | 4 +++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/check/default.nix b/pkgs/development/libraries/check/default.nix
index 3841878341c1..3bfcde57422d 100644
--- a/pkgs/development/libraries/check/default.nix
+++ b/pkgs/development/libraries/check/default.nix
@@ -1,4 +1,6 @@
-{ fetchurl, stdenv }:
+{ fetchurl, stdenv
+, CoreServices
+}:
 
 stdenv.mkDerivation rec {
   name = "check-${version}";
@@ -12,6 +14,8 @@ stdenv.mkDerivation rec {
   # Test can randomly fail: http://hydra.nixos.org/build/7243912
   doCheck = false;
 
+  buildInputs = stdenv.lib.optional stdenv.isDarwin CoreServices;
+
   meta = with stdenv.lib; {
     description = "Unit testing framework for C";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da80a4ee8cb4..18c1d365e702 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6049,7 +6049,9 @@ let
 
   cgui = callPackage ../development/libraries/cgui {};
 
-  check = callPackage ../development/libraries/check { };
+  check = callPackage ../development/libraries/check {
+    inherit (darwin.apple_sdk.frameworks) CoreServices;
+  };
 
   chipmunk = callPackage ../development/libraries/chipmunk {};
 
