From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron: libappindicator-gtk3 for tray icons
Date: Fri, 08 Nov 2019 16:18:17 +0000
Message-ID: <73058.patch.d566fb520784@nixpkgs.nixlore.dev>
In-Reply-To: <73058@nixpkgs.nixlore.dev>
References: <73058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73058/commits/d566fb520784eb6527e138c9de84d5e75a6e4994
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/5.x.nix | 18 ++++++++++++++++--
 pkgs/development/tools/electron/6.x.nix | 18 ++++++++++++++++--
 2 files changed, 32 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/electron/5.x.nix b/pkgs/development/tools/electron/5.x.nix
index 0b993ccf2a77..c127d89cdb86 100644
--- a/pkgs/development/tools/electron/5.x.nix
+++ b/pkgs/development/tools/electron/5.x.nix
@@ -1,4 +1,16 @@
-{ stdenv, libXScrnSaver, makeWrapper, fetchurl, wrapGAppsHook, gtk3, unzip, atomEnv, libuuid, at-spi2-atk, at-spi2-core }:
+{ stdenv
+, libXScrnSaver
+, makeWrapper
+, fetchurl
+, wrapGAppsHook
+, gtk3
+, unzip
+, atomEnv
+, libappindicator-gtk3
+, libuuid
+, at-spi2-atk
+, at-spi2-core
+}:
 
 let
   version = "5.0.8";
@@ -54,7 +66,9 @@ let
 
       patchelf \
         --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-        --set-rpath "${atomEnv.libPath}:${stdenv.lib.makeLibraryPath [ libuuid at-spi2-atk at-spi2-core ]}:$out/lib/electron" \
+        --set-rpath "${atomEnv.libPath}:${stdenv.lib.makeLibraryPath [
+            libappindicator-gtk3 libuuid at-spi2-atk at-spi2-core
+          ]}:$out/lib/electron" \
         $out/lib/electron/electron
 
       wrapProgram $out/lib/electron/electron \
diff --git a/pkgs/development/tools/electron/6.x.nix b/pkgs/development/tools/electron/6.x.nix
index 5d412848d2d6..ebd97767813f 100644
--- a/pkgs/development/tools/electron/6.x.nix
+++ b/pkgs/development/tools/electron/6.x.nix
@@ -1,4 +1,16 @@
-{ stdenv, libXScrnSaver, makeWrapper, fetchurl, wrapGAppsHook, gtk3, unzip, atomEnv, libuuid, at-spi2-atk, at-spi2-core}:
+{ stdenv
+, libXScrnSaver
+, makeWrapper
+, fetchurl
+, wrapGAppsHook
+, gtk3
+, unzip
+, atomEnv
+, libappindicator-gtk3
+, libuuid
+, at-spi2-atk
+, at-spi2-core
+}:
 
 let
   version = "6.0.1";
@@ -54,7 +66,9 @@ let
 
       patchelf \
         --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-        --set-rpath "${atomEnv.libPath}:${stdenv.lib.makeLibraryPath [ libuuid at-spi2-atk at-spi2-core ]}:$out/lib/electron" \
+        --set-rpath "${atomEnv.libPath}:${stdenv.lib.makeLibraryPath [
+            libappindicator-gtk3 libuuid at-spi2-atk at-spi2-core
+          ]}:$out/lib/electron" \
         $out/lib/electron/electron
 
       wrapProgram $out/lib/electron/electron \
