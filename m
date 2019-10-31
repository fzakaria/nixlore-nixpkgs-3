From: "Lars Gregori" <github@larsgregori.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] move attributes inside derivation (by Lassulus)
Date: Thu, 31 Oct 2019 20:29:37 +0000
Message-ID: <72385.patch.7c6c457be23b@nixpkgs.nixlore.dev>
In-Reply-To: <72385@nixpkgs.nixlore.dev>
References: <72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72385/commits/7c6c457be23ba3ab0edb4dd33e5f22a02801f1ce
X-GitHub-Login: choas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sapmachine/11.nix      | 9 +++------
 pkgs/development/compilers/sapmachine/default.nix | 9 +++------
 2 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/sapmachine/11.nix b/pkgs/development/compilers/sapmachine/11.nix
index 27d196d8f927..4c4e4b327dc4 100644
--- a/pkgs/development/compilers/sapmachine/11.nix
+++ b/pkgs/development/compilers/sapmachine/11.nix
@@ -1,6 +1,8 @@
 { stdenv, fetchurl, unzip }:
 
-let
+stdenv.mkDerivation rec {
+  pname = "sapmachine";
+
   version = "11.0.5";
 
   sha256_linux = "f8b849bbd044acfd38972987305bd4c8bf5706a794ec12b51f1ed747a492ca55";
@@ -10,11 +12,6 @@ let
   sha256 = if stdenv.isDarwin then sha256_darwin else sha256_linux;
   homepath = if stdenv.isDarwin then "Contents/Home" else ".";
 
-in stdenv.mkDerivation rec {
-  inherit version platform sha256 homepath;
-
-  name = "sapmachine";
-
   src = fetchurl {
     url = "https://github.com/SAP/SapMachine/releases/download/sapmachine-${version}/sapmachine-jdk-${version}_${platform}-x64_bin.tar.gz";
     sha256 = sha256;
diff --git a/pkgs/development/compilers/sapmachine/default.nix b/pkgs/development/compilers/sapmachine/default.nix
index c9aa86530dc0..6528e876a395 100644
--- a/pkgs/development/compilers/sapmachine/default.nix
+++ b/pkgs/development/compilers/sapmachine/default.nix
@@ -1,6 +1,8 @@
 { stdenv, fetchurl, unzip }:
 
-let
+stdenv.mkDerivation rec {
+  pname = "sapmachine";
+
   version = "13.0.1";
 
   sha256_linux = "21b2a4d3d80bb8434235e9416d347967ca4714e1c54e49136e739b8447c87e56";
@@ -10,11 +12,6 @@ let
   sha256 = if stdenv.isDarwin then sha256_darwin else sha256_linux;
   homepath = if stdenv.isDarwin then "Contents/Home" else ".";
 
-in stdenv.mkDerivation rec {
-  inherit version platform sha256 homepath;
-
-  name = "sapmachine";
-
   src = fetchurl {
     url = "https://github.com/SAP/SapMachine/releases/download/sapmachine-${version}/sapmachine-jdk-${version}_${platform}-x64_bin.tar.gz";
     sha256 = sha256;
