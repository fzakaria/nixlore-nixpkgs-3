From: "Nia" <46850780+nyakase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] tetrio-plus: add darwin support
Date: Sat, 02 Jan 2027 14:11:25 +0000
Message-ID: <610635.patch.26476845071e@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/26476845071e093e5ba5952d72266d79e1fc8a56
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetrio-plus/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tetrio-plus/package.nix b/pkgs/by-name/te/tetrio-plus/package.nix
index 1c976c40a798..5d27def019e4 100644
--- a/pkgs/by-name/te/tetrio-plus/package.nix
+++ b/pkgs/by-name/te/tetrio-plus/package.nix
@@ -13,6 +13,8 @@
 }:
 
 let
+  inherit (stdenv.hostPlatform) isDarwin;
+
   version = "0.28.5";
   tag = "electron-${version}-tetrio-v${tetrio-desktop.version}";
 
@@ -28,6 +30,12 @@ let
     hash = "sha256-ZU4ObEpJwnC71V5IemG5XWNbX/xvlWdKsXulus7ec5A=";
   };
 
+  vanillaAsar =
+    if isDarwin then
+      "${tetrio-desktop.src}/TETR.IO.app/Contents/Resources/app.asar"
+    else
+      "${tetrio-desktop.src}/opt/TETR.IO/resources/app.asar";
+
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "tetrio-plus";
@@ -45,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # tetrio-plus expects the vanilla asar to be extracted into 'out' and
     # 'out' is the directory containing the final patched asar's contents
-    asar extract ${tetrio-desktop.src}/opt/TETR.IO/resources/app.asar out
+    asar extract ${vanillaAsar} out
 
     # Install custom package.json/yarn.lock that describe the additional node
     # dependencies that tetrio-plus needs to run, and install them in our output
@@ -62,9 +70,15 @@ stdenv.mkDerivation (finalAttrs: {
 
     cd ..
 
+    ${lib.optionalString isDarwin ''
+      # This check isn't useful since the darwin asar's hash is different
+      substituteInPlace scripts/build-electron.js \
+        --replace-fail "actualHash.toLowerCase() != vanillaHash.toLowerCase()" "false"
+    ''}
+
     # The included build script expects the vanilla asar located here
     # This patches the vanilla code to load the tetrio-plus code
-    ln -s ${tetrio-desktop.src}/opt/TETR.IO/resources/app.asar app.asar
+    ln -s ${vanillaAsar} app.asar
     node ./scripts/build-electron.js
 
     # Actually install tetrio-plus where the above patch script expects
@@ -105,6 +119,6 @@ stdenv.mkDerivation (finalAttrs: {
       lib.licenses.unfree
     ];
     maintainers = with lib.maintainers; [ huantian ];
-    platforms = lib.platforms.linux;
+    inherit (tetrio-desktop.meta) platforms;
   };
 })
