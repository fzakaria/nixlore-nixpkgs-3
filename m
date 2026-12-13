From: "C0D3 M4513R" <28912031+C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitfocus-companion: more customisation over LD_LIBRARY_PATH
Date: Sun, 13 Dec 2026 01:38:19 +0000
Message-ID: <601630.patch.2c88222c0f55@nixpkgs.nixlore.dev>
In-Reply-To: <601630@nixpkgs.nixlore.dev>
References: <601630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601630/commits/2c88222c0f553d8dae6efe969ff49bdfd0a8343c
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit makes the LD_LIBRARY_PATH user customisable, via overrides.
This also changes the LD_LIBRARY_PATH in the wrapper to add onto it, instead of completely replacing LD_LIBRARY_PATH.

Signed-off-by: C0D3 M4513R <28912031+C0D3-M4513R@users.noreply.github.com>
---
 pkgs/by-name/bi/bitfocus-companion/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
index 964635cf4bb6..d80b099caea8 100644
--- a/pkgs/by-name/bi/bitfocus-companion/package.nix
+++ b/pkgs/by-name/bi/bitfocus-companion/package.nix
@@ -11,6 +11,9 @@
   libusb1,
   electron,
   makeWrapper,
+  nix-update-script,
+
+  moduleLibraries ? [ ],
 }:
 
 let
@@ -24,6 +27,11 @@ let
     }
   ) (lib.importJSON ./builtin-surface-modules.json);
 
+  defaultLibs = [
+    udev
+    libusb1
+  ];
+
   selectSystem =
     attrs:
     attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
@@ -81,10 +89,8 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libusb1
     nodejs_26
     electron
-    udev
   ];
 
   missingHashes = ./missing-hashes.json;
@@ -140,12 +146,7 @@ stdenv.mkDerivation rec {
 
     makeWrapper ${lib.getExe nodejs_26} $out/bin/bitfocus-companion \
       --add-flags $out/share/bitfocus-companion/dist/main.js \
-      --set LD_LIBRARY_PATH "${
-        lib.makeLibraryPath [
-          libusb1
-          udev
-        ]
-      }" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath (moduleLibraries ++ defaultLibs)}" \
       --set NODE_PATH $out/share/bitfocus-companion/node_modules
 
     runHook postInstall
