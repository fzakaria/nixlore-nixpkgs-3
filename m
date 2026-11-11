From: "amusingimpala75" <69653100+amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cogfly: add darwin build
Date: Wed, 11 Nov 2026 05:30:36 +0000
Message-ID: <586565.patch.225ed82bf4eb@nixpkgs.nixlore.dev>
In-Reply-To: <586565@nixpkgs.nixlore.dev>
References: <586565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586565/commits/225ed82bf4eb97a2ff9f47cb1b5d3511fbf9103d
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cogfly/package.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cogfly/package.nix b/pkgs/by-name/co/cogfly/package.nix
index 569c72ec872d..7b3552494741 100644
--- a/pkgs/by-name/co/cogfly/package.nix
+++ b/pkgs/by-name/co/cogfly/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     copyDesktopItems
   ];
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     zenity
   ];
 
@@ -70,14 +70,28 @@ stdenv.mkDerivation (finalAttrs: {
     cp build/libs/${lib.strings.toSentenceCase finalAttrs.pname}-${finalAttrs.version}.jar $out/bin
 
     makeWrapper ${lib.getExe temurin-jre-bin-25} $out/bin/cogfly \
+      ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+        --add-flags "-Xdock:name=Cogfly" \
+        --add-flags "-Xdock:icon=$out/share/icons/hicolor/128x128/apps/cogfly.png" \
+      ''} \
       --add-flags "-jar $out/bin/${lib.strings.toSentenceCase finalAttrs.pname}-${finalAttrs.version}.jar" \
-      --prefix PATH : ${lib.makeBinPath [ zenity ]}
+      ${lib.optionalString stdenv.hostPlatform.isLinux ''
+        --prefix PATH : ${lib.makeBinPath [ zenity ]}
+      ''}
 
     copyDesktopItems
 
     install -m 444 -D resources/icons/icon.png $out/share/icons/cogfly
     install -m 444 -D resources/icons/icon.png $out/share/icons/hicolor/128x128/apps/cogfly.png
-  '';
+  ''
+  + (lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p \
+      $out/Applications/Cogfly.app/Contents/MacOS \
+      $out/Applications/Cogfly.app/Contents/Resources
+    cp $out/bin/cogfly $out/Applications/Cogfly.app/Contents/MacOS/Cogfly
+    cp resources/mac/Info.plist $out/Applications/Cogfly.app/Contents/Info.plist
+    cp resources/icons/icon.icns $out/Applications/Cogfly.app/Contents/Resources/Cogfly.icns
+  '');
 
   passthru.updateScript = nix-update-script { };
 
@@ -92,6 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "cogfly";
     platforms = [
       "x86_64-linux"
+      "aarch64-darwin"
     ];
   };
 })
