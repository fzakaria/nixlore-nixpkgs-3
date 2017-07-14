From: "wisut hantanong" <wizzup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] python-packages.nix cleanup : remove pkgs
Date: Fri, 14 Jul 2017 10:28:08 +0000
Message-ID: <27379.patch.a9ab6fd782bd@nixpkgs.nixlore.dev>
In-Reply-To: <27379@nixpkgs.nixlore.dev>
References: <27379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27379/commits/a9ab6fd782bd76af77a8a27020dea3969af7ec9a
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/discid/default.nix      | 7 ++++---
 pkgs/development/python-modules/pygame_sdl2/default.nix | 2 +-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/discid/default.nix b/pkgs/development/python-modules/discid/default.nix
index 5eb000c6bb8f..589d2cdc5d28 100644
--- a/pkgs/development/python-modules/discid/default.nix
+++ b/pkgs/development/python-modules/discid/default.nix
@@ -1,6 +1,7 @@
 {
-  stdenv, lib, pkgs,
-  buildPythonPackage, fetchPypi
+stdenv, lib,
+buildPythonPackage, fetchPypi,
+libdiscid
 }:
 
 buildPythonPackage rec {
@@ -22,6 +23,6 @@ buildPythonPackage rec {
 
   patchPhase = ''
     substituteInPlace discid/libdiscid.py \
-      --replace '_open_library(_LIB_NAME)' "_open_library('${pkgs.libdiscid}/lib/libdiscid.so.0')"
+      --replace '_open_library(_LIB_NAME)' "_open_library('${libdiscid}/lib/libdiscid.so.0')"
   '';
 }
diff --git a/pkgs/development/python-modules/pygame_sdl2/default.nix b/pkgs/development/python-modules/pygame_sdl2/default.nix
index e632674a5b75..bea106f37225 100644
--- a/pkgs/development/python-modules/pygame_sdl2/default.nix
+++ b/pkgs/development/python-modules/pygame_sdl2/default.nix
@@ -1,5 +1,5 @@
 {
-stdenv, lib, pkgs, buildPythonPackage, fetchFromGitHub,
+stdenv, lib, buildPythonPackage, fetchFromGitHub,
 cython, SDL2, SDL2_image, SDL2_ttf, SDL2_mixer, libjpeg, libpng
 }:
 
