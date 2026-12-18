From: "Rachala Raj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] caelestia-shell: 2.5.0 -> 2.6.0
Date: Fri, 18 Dec 2026 16:04:33 +0000
Message-ID: <604270.patch.d84f3a808b25@nixpkgs.nixlore.dev>
In-Reply-To: <604270@nixpkgs.nixlore.dev>
References: <604270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604270/commits/d84f3a808b25bab53b7b3ed70640ea1d8d9b000f
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218160433.FJ7-uqPv4pW5z1G4qZdJLeZ1YfNLaEuXbH85FmpGFLw@z>

Add qt6.qtmultimedia for the new video wallpaper support and patch the new visage PAM module path for NixOS.
---
 pkgs/by-name/ca/caelestia-shell/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/caelestia-shell/package.nix b/pkgs/by-name/ca/caelestia-shell/package.nix
index fdfe56bb6fdc..4d002f93a1b6 100644
--- a/pkgs/by-name/ca/caelestia-shell/package.nix
+++ b/pkgs/by-name/ca/caelestia-shell/package.nix
@@ -33,8 +33,8 @@
   withCli ? true,
 }:
 let
-  version = "2.5.0";
-  rev = "d999d4878ee4cec134168e60d913714566a8cfa6";
+  version = "2.6.0";
+  rev = "e357dfb27efd6fdc1313cf6f39e6003df4429a3b";
 
   m3shapes_src = fetchFromGitHub {
     owner = "soramanew";
@@ -75,7 +75,7 @@ let
 
   shellSrc = fetchurl {
     url = "https://github.com/caelestia-dots/shell/releases/download/v${version}/caelestia-shell-v${version}.tar.gz";
-    hash = "sha256-a++f7/n5xq/rb98Lm7HPw8/X3/TCoCDoB51nIJdfO2o=";
+    hash = "sha256-V1p9a3YigLvwq8SvB9OfXX4IbpU8+yv5KZ346Sd3br0=";
   };
 
   extras = stdenv.mkDerivation {
@@ -108,6 +108,7 @@ let
     buildInputs = [
       qt6.qtbase
       qt6.qtdeclarative
+      qt6.qtmultimedia
       qt6.qtshadertools
       libqalculate
       pipewire
@@ -168,6 +169,7 @@ stdenv.mkDerivation {
     xkeyboard-config
     qt6.qtbase
     qt6.qtimageformats
+    qt6.qtmultimedia
   ];
 
   cmakeFlags = [
@@ -181,6 +183,8 @@ stdenv.mkDerivation {
       --replace-fail pam_fprintd.so /run/current-system/sw/lib/security/pam_fprintd.so
     substituteInPlace assets/pam.d/howdy \
       --replace-fail pam_howdy.so /run/current-system/sw/lib/security/pam_howdy.so
+    substituteInPlace assets/pam.d/visage \
+      --replace-fail pam_visage.so /run/current-system/sw/lib/security/pam_visage.so
   '';
 
   postInstall = ''
