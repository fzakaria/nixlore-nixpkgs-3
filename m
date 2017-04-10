From: "NWDD" <nwdd+nixos@no.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jucipp: removed imagemagick dependency
Date: Mon, 10 Apr 2017 00:17:10 +0000
Message-ID: <24788.patch.9eba39493cd6@nixpkgs.nixlore.dev>
In-Reply-To: <24788@nixpkgs.nixlore.dev>
References: <24788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24788/commits/9eba39493cd63649decc71c59b3af141299859e8
X-GitHub-Login: xNWDD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was used earlier during package development to raster the icon,
decided it was better to wait for svgs to get fixed, forgot to clean
---
 pkgs/applications/editors/jucipp/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/jucipp/default.nix b/pkgs/applications/editors/jucipp/default.nix
index 5eaf7261a2e4..4d881657c4f0 100644
--- a/pkgs/applications/editors/jucipp/default.nix
+++ b/pkgs/applications/editors/jucipp/default.nix
@@ -1,8 +1,7 @@
-{ config, stdenv, fetchgit, imagemagick, gnome3, at_spi2_core, libcxx,
+{ config, stdenv, fetchgit, makeWrapper, gnome3, at_spi2_core, libcxx,
   boost, epoxy, cmake, aspell, llvmPackages, libgit2, pkgconfig, pcre,
   libXdmcp, libxkbcommon, libpthreadstubs, wrapGAppsHook, aspellDicts,
-  coreutils, glibc, makeWrapper, dbus_libs, openssl, libxml2, gnumake,
-  ctags, }:
+  coreutils, glibc, dbus_libs, openssl, libxml2, gnumake, ctags }:
 
 with stdenv.lib;
 
@@ -27,7 +26,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig wrapGAppsHook ];
   buildInputs = [
-    imagemagick
     dbus_libs
     openssl
     libxml2
