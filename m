From: "Christopher A. Williamson" <home@chrisaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] Added various fixes for new rambox-pro pkg
Date: Sun, 28 Apr 2019 16:50:24 +0000
Message-ID: <60380.patch.6c9a773beeb5@nixpkgs.nixlore.dev>
In-Reply-To: <60380@nixpkgs.nixlore.dev>
References: <60380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60380/commits/6c9a773beeb5b41f63e52105f0600dd6d8016ed2
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/rambox-pro/default.nix  | 8 ++++----
 pkgs/top-level/all-packages.nix                           | 2 ++
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix b/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
index 43ed8124d2cd..c326d9c72535 100644
--- a/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
@@ -1,6 +1,6 @@
-{ autoPatchelfHook, fetchurl, makeWrapper, nodePackages, nss, stdenv, xorg }:
+{ autoPatchelfHook, electron, fetchurl, makeDesktopItem, makeWrapper, nodePackages, nss, stdenv, xdg_utils, xorg }:
 
-rambox-pro = stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   name = "rambox-pro-${version}";
   version = "1.1.2";
 
@@ -24,9 +24,9 @@ rambox-pro = stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
-    makeWrapper ${pkgs.electron}/lib/electron/.electron-wrapped $out/bin/ramboxpro \
+    makeWrapper ${electron}/lib/electron/.electron-wrapped $out/bin/ramboxpro \
       --add-flags "$out/opt/RamboxPro/resources/app.asar.unpacked --without-update" \
-      --prefix PATH : ${pkgs.xdg_utils}/bin
+      --prefix PATH : ${xdg_utils}/bin
   '';
 
   desktopItem = makeDesktopItem {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67aefc86dce9..d42376b132c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5347,6 +5347,8 @@ in
 
   rambox = callPackage ../applications/networking/instant-messengers/rambox { };
 
+  rambox-pro = callPackage ../applications/networking/instant-messengers/rambox-pro { };
+
   ranger = callPackage ../applications/misc/ranger { };
 
   rarcrack = callPackage ../tools/security/rarcrack { };
