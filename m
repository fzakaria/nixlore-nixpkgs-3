From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] mozillavpn: migrate to fetchGoModules
Date: Tue, 15 Dec 2026 01:12:59 +0000
Message-ID: <602594.patch.6158d3f70e07@nixpkgs.nixlore.dev>
In-Reply-To: <602594@nixpkgs.nixlore.dev>
References: <602594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602594/commits/6158d3f70e072675228470f03a5c1d81404eb76d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/mo/mozillavpn/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/mozillavpn/package.nix b/pkgs/by-name/mo/mozillavpn/package.nix
index 196e2c3556ce..ac047f437ae7 100644
--- a/pkgs/by-name/mo/mozillavpn/package.nix
+++ b/pkgs/by-name/mo/mozillavpn/package.nix
@@ -1,9 +1,9 @@
 {
   _experimental-update-script-combinators,
-  buildGoModule,
   cargo,
   cmake,
   fetchFromGitHub,
+  fetchGoModules,
   fetchpatch,
   go,
   lib,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
   ];
 
-  netfilter = buildGoModule {
+  netfilter = fetchGoModules {
     pname = "${finalAttrs.pname}-netfilter";
     inherit (finalAttrs)
       version
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
       patches
       ;
     modRoot = "linux/netfilter";
-    vendorHash = "sha256-RDSZdmQ31RW4PjZsula9V/asT36GJRdxlAHV/wX2DS8=";
+    hash = "sha256-RDSZdmQ31RW4PjZsula9V/asT36GJRdxlAHV/wX2DS8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace extension/socks5proxy/bin/CMakeLists.txt \
       --replace-fail '${"$"}{SYSTEMD_UNIT_DIR}' '${"$"}{CMAKE_INSTALL_LIBDIR}/systemd/system'
 
-    ln -s '${finalAttrs.netfilter.goModules}' linux/netfilter/vendor
+    ln -s '${finalAttrs.netfilter}' linux/netfilter/vendor
 
     patchShebangs scripts/utils/xlifftool.py
   '';
