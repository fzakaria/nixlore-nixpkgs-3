From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] kdeWrapper: include wrappers in path
Date: Sun, 31 Jul 2016 14:49:50 +0000
Message-ID: <17402.patch.d1d38f2888ab@nixpkgs.nixlore.dev>
In-Reply-To: <17402@nixpkgs.nixlore.dev>
References: <17402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17402/commits/d1d38f2888ab63e83ee412a526e017a91a1b57ba
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kde-frameworks/kde-wrapper.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/kde-wrapper.nix b/pkgs/development/libraries/kde-frameworks/kde-wrapper.nix
index 3d0c104c9053..ea4d5acfa3b4 100644
--- a/pkgs/development/libraries/kde-frameworks/kde-wrapper.nix
+++ b/pkgs/development/libraries/kde-frameworks/kde-wrapper.nix
@@ -5,7 +5,7 @@ drv:
 { targets, paths }:
 
 let
-  env = kdeEnv drv.name ([ drv ] ++ paths);
+  env = kdeEnv drv paths;
 in
 stdenv.mkDerivation {
   inherit (drv) name;
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
         if [ -a "$drv/$t" ]; then
             makeWrapper "$drv/$t" "$out/$t" \
                 --argv0 '"$0"' \
-                --suffix PATH : "$env/bin" \
+                --suffix PATH : "$out/bin:$env/bin" \
                 --prefix XDG_CONFIG_DIRS : "$env/etc/xdg" \
                 --prefix XDG_DATA_DIRS : "$env/share" \
                 --set QML_IMPORT_PATH "$env/lib/qt5/imports" \
