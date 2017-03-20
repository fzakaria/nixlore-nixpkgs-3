From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypi2nix: add setuptool dependency
Date: Mon, 20 Mar 2017 09:46:02 +0000
Message-ID: <24117.patch.b69bbcdf146f@nixpkgs.nixlore.dev>
In-Reply-To: <24117@nixpkgs.nixlore.dev>
References: <24117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24117/commits/b69bbcdf146f2553efbee61ab2c2464d87a5a978
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #24111.
---
 pkgs/development/tools/pypi2nix/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/pypi2nix/default.nix b/pkgs/development/tools/pypi2nix/default.nix
index 1e6b6690e71b..22a773234b0c 100644
--- a/pkgs/development/tools/pypi2nix/default.nix
+++ b/pkgs/development/tools/pypi2nix/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, python, zip, makeWrapper, nix, nix-prefetch-scripts
+{ stdenv, fetchurl, fetchzip, python, zip, makeWrapper, nix, nix-prefetch-scripts
 }:
 
 let
@@ -20,12 +20,19 @@ let
     sha256 = "0d5fwxmw4ibynk3imph3n4n84m0n3ib1vj339fxhkqri0qd4767d";
   };
 
+  # We use this version since it doesn't have any dependencies!
+  setuptools = fetchzip {
+    url = "https://pypi.python.org/packages/dc/8c/7c9869454bdc53e72fb87ace63eac39336879eef6f2bf96e946edbf03e90/setuptools-33.1.1.zip";
+    sha256 = "01j1687xqlxwayc05f0032s7r1k58szdg7ads1lfqcrgx2dkfgmh";
+  };
+
 in stdenv.mkDerivation rec {
   name = "pypi2nix-${version}";
   srcs = [
     src
     click
     requests
+    setuptools
   ];
   buildInputs = [ python zip makeWrapper nix.out nix-prefetch-scripts ];
   sourceRoot = ".";
@@ -35,6 +42,7 @@ in stdenv.mkDerivation rec {
 
     mv click-*/click                    $out/pkgs/click
     mv requests-*/requests              $out/pkgs/
+    mv setuptools-*/pkg_resources       $out/pkgs/
 
     if [ "$IN_NIX_SHELL" != "1" ]; then
       if [ -e git-export ]; then
