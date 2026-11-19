From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bstone: add desktop entry and icon
Date: Thu, 19 Nov 2026 15:01:37 +0000
Message-ID: <590489.patch.bec9b52aea56@nixpkgs.nixlore.dev>
In-Reply-To: <590489@nixpkgs.nixlore.dev>
References: <590489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590489/commits/bec9b52aea5633dc81d33d8de8d65d136461f6d0
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119150137.-ZlqokRNWsCjfzrDXX1qF5NnmWPILnid8yEQ-faL_YI@z>

---
 pkgs/by-name/bs/bstone/package.nix | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bs/bstone/package.nix b/pkgs/by-name/bs/bstone/package.nix
index 30f24cbf76fa..f001d01a7339 100644
--- a/pkgs/by-name/bs/bstone/package.nix
+++ b/pkgs/by-name/bs/bstone/package.nix
@@ -3,6 +3,9 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  copyDesktopItems,
+  icoutils,
+  makeDesktopItem,
   nix-update-script,
   openal,
   sdl2-compat,
@@ -34,7 +37,11 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'register_destroy_at();' ""
   '';
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    copyDesktopItems
+    icoutils
+  ];
 
   buildInputs = [
     openal
@@ -61,6 +68,12 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/{bin,share/doc/bstone}
     mv $out/bstone $out/bin
     mv $out/*.txt $out/share/doc/bstone
+
+    icotool -x $src/src/bstone/src/resources/win32/bstone_icon.ico
+    for f in bstone_icon_*.png; do
+      res=$(basename "$f" .png | cut -d_ -f4 | cut -dx -f1-2)
+      install -Dm644 "$f" "$out/share/icons/hicolor/$res/apps/bstone.png"
+    done
   '';
 
   doInstallCheck = true;
@@ -70,6 +83,20 @@ stdenv.mkDerivation (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "bstone";
+      categories = [
+        "Game"
+        "ActionGame"
+      ];
+      comment = finalAttrs.meta.description;
+      desktopName = "BStone";
+      exec = "bstone";
+      icon = "bstone";
+    })
+  ];
+
   preVersionCheck = ''
     export SDL_VIDEODRIVER=dummy
   '';
