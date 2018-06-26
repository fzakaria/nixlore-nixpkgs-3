From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "atom-beta: fix build (#42622)"
Date: Tue, 26 Jun 2018 18:58:54 +0000
Message-ID: <42628.patch.6f732f656028@nixpkgs.nixlore.dev>
In-Reply-To: <42628@nixpkgs.nixlore.dev>
References: <42628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42628/commits/6f732f65602889ab2680cb09ad2bd4a6cfc620c1
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 9e02afcd80043f57e193bdc0f31a7745ffd2164f.
---
 pkgs/applications/editors/atom/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/atom/default.nix b/pkgs/applications/editors/atom/default.nix
index 6efa831d2588..c37064ee6000 100644
--- a/pkgs/applications/editors/atom/default.nix
+++ b/pkgs/applications/editors/atom/default.nix
@@ -1,7 +1,7 @@
 { stdenv, pkgs, fetchurl, lib, makeWrapper, gvfs, atomEnv}:
 
 let
-  common = pname: {version, sha256, beta}: stdenv.mkDerivation rec {
+  common = pname: {version, sha256}: stdenv.mkDerivation rec {
     name = "${pname}-${version}";
     inherit version;
 
@@ -36,7 +36,7 @@ let
         --set-rpath "${atomEnv.libPath}" \
         $share/resources/app/apm/bin/node
       patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-        $out/share/atom${lib.optionalString beta "-beta"}/resources/app.asar.unpacked/node_modules/symbols-view/vendor/ctags-linux
+        $out/share/atom/resources/app.asar.unpacked/node_modules/symbols-view/vendor/ctags-linux
 
       dugite=$share/resources/app.asar.unpacked/node_modules/dugite
       rm -f $dugite/git/bin/git
@@ -62,12 +62,10 @@ in stdenv.lib.mapAttrs common {
   atom = {
     version = "1.28.0";
     sha256 = "0k09316897qb9ypkqm6w78nz7sj5385xfdm9bm97m8pka7v61g7h";
-    beta = false;
   };
 
   atom-beta = {
     version = "1.29.0-beta0";
     sha256 = "05xk63wsjfssf8ckph2bgrxaf99fhz3gs8n8pira8cc9yjk7diz7";
-    beta = true;
   };
 }
