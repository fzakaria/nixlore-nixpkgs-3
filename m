From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheat-engine: init at 7.7.3.1
Date: Wed, 16 Dec 2026 14:43:03 +0000
Message-ID: <560244.r6373442429@nixpkgs.nixlore.dev>
In-Reply-To: <560244@nixpkgs.nixlore.dev>
References: <560244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560244#pullrequestreview-6373442429
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you apply this diff to your checkout? This should still work, but I haven't verified myself. Thanks.

``` diff
--- a/pkgs/by-name/ch/cheat-engine/package.nix
+++ b/pkgs/by-name/ch/cheat-engine/package.nix
@@ -7,7 +7,6 @@
   copyDesktopItems,
   makeDesktopItem,
-  makeWrapper,
   wrapGAppsHook3,
   qt6Packages,
   libGL,
@@ -16,10 +15,6 @@
   zlib,
 }:
 let
-  runtimeLibs = [
-    libGL
-  ];
-
   # The zip ships no app icon, so use the official logo from the
   # cheat-engine repo, pinned to a commit for reproducibility.
   icon = fetchurl {
     url = "https://raw.githubusercontent.com/cheat-engine/cheat-engine/ec45d5f47f92a239ba0bf51ec5d04a7509c3fd37/Cheat%20Engine/images/celogo.png";
-    sha256 = "sha256-MNq3cEvgjE7Jl5isoajMTt2CutdjuvwKidZdM0aYFuo=";
+    hash = "sha256-MNq3cEvgjE7Jl5isoajMTt2CutdjuvwKidZdM0aYFuo=";
   };
 in
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cheat-engine";
   version = "7.7.3.1";
 
   src = fetchurl {
-    url = "https://cheatengine.org/download/CheatEngineLinux7731.zip";
+    url = "https://cheatengine.org/download/CheatEngineLinux${
+      lib.replaceStrings [ "." ] [ "" ] finalAttrs.version
+    }.zip";
     hash = "sha256-uL9c7Ytgjttf/s7j9b2kiY6qn/6k96L3ZGj/jCWNxCo=";
   };
 
   __structuredAttrs = true;
   strictDeps = true;
 
   nativeBuildInputs = [
     unzip
     autoPatchelfHook
     copyDesktopItems
-    makeWrapper
 
     wrapGAppsHook3
     qt6Packages.wrapQtAppsHook
   ];
 
@@ -57,23 +52,24 @@
     })
   ];
 
-  dontBuild = true;
   dontConfigure = true;
+  dontBuild = true;
   dontWrapGApps = true;
   dontWrapQtApps = true;
 
   unpackPhase = ''
+    runHook preUnpack
     unzip -q "$src"
+    runHook postUnpack
   '';
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/cheat-engine $out/bin
-    cp -r ./* $out/share/cheat-engine/
-    install -Dm644 ${icon} $out/share/icons/hicolor/128x128/apps/cheat-engine.png
+    mkdir -p "$out/share/cheat-engine" "$out/bin"
+    cp -r ./* "$out/share/cheat-engine/"
+    install -Dm644 "${icon}" "$out/share/icons/hicolor/128x128/apps/cheat-engine.png"
 
     runHook postInstall
   '';
 
   preFixup = ''
     makeWrapper \
-      $out/share/cheat-engine/cheatengine-x86_64 \
-      $out/bin/cheat-engine \
+      "$out/share/cheat-engine/cheatengine-x86_64" \
+      "$out/bin/cheat-engine" \
       "''${gappsWrapperArgs[@]}" \
       "''${qtWrapperArgs[@]}" \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
-      --chdir $out/share/cheat-engine
+      --chdir "$out/share/cheat-engine"
   '';
 
   # No GitHub/GitLab/etc. release source nix-update can check, so this ships
   # a custom script that reads the version off the downloads page.
   passthru.updateScript = [ ./update.sh ];
 
   meta = {
     description = "Memory scanner/debugger for games, used for educational purposes";
     homepage = "https://cheatengine.org/";
     license = lib.licenses.unfree;
     knownVulnerabilities = [
       "Author may include malware and adware"
     ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     platforms = lib.platforms.linux;
     mainProgram = "cheat-engine";
     maintainers = [ lib.maintainers.mschuwalow ];
   };
-}
+})
--- a/pkgs/by-name/ch/cheat-engine/update.sh
+++ b/pkgs/by-name/ch/cheat-engine/update.sh
@@ -62,5 +62,4 @@
 
 replace_lit "version = \"$old_version\"" "version = \"$new_version\"" "$deriv_file"
-replace_lit "url = \"$old_url\"" "url = \"$new_url\"" "$deriv_file"
 replace_lit "hash = \"$old_hash\"" "hash = \"$new_hash\"" "$deriv_file"
```
