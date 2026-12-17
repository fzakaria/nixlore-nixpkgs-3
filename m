From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bstone: modernize, add Darwin
Date: Thu, 17 Dec 2026 16:17:14 +0000
Message-ID: <590489.c7812427583@nixpkgs.nixlore.dev>
In-Reply-To: <590489@nixpkgs.nixlore.dev>
References: <590489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590489#issuecomment-7812427583
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217161714.eofXeutF7wJKZbxbdsWJFrLOqx54SViDs019-OshvpM@z>

Diff with some suggestions and the darwin fixes. At first launch the game displays the resolution wrong, but exiting and opening it again fixes it (it saves the resolution into the config file). Upstream already fixed that in their wip branch, so for now that's fine.

Diff here:
```diff
--- a/pkgs/by-name/bs/bstone/package.nix
+++ b/pkgs/by-name/bs/bstone/package.nix
@@ -4,8 +4,11 @@
   fetchFromGitHub,
   cmake,
   copyDesktopItems,
+  desktopToDarwinBundle,
   icoutils,
   makeDesktopItem,
+  makeWrapper,
+  moltenvk,
   nix-update-script,
   openal,
   sdl2-compat,
@@ -41,6 +44,10 @@
     cmake
     copyDesktopItems
     icoutils
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
+    makeWrapper
   ];
 
   buildInputs = [
@@ -54,6 +61,11 @@
   # process::open_file_or_url test
   nativeCheckInputs = [ xdg-utils ];
 
+  # The test runner links to a test library that is not installed in $out
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export DYLD_LIBRARY_PATH="$NIX_BUILD_TOP/tests/bstone_tests"
+  '';
+
   checkPhase = ''
     runHook preCheck
     cmake --install . --prefix "$NIX_BUILD_TOP/tests"
@@ -74,8 +86,34 @@
       res=$(basename "$f" .png | cut -d_ -f4 | cut -dx -f1-2)
       install -Dm644 "$f" "$out/share/icons/hicolor/$res/apps/bstone.png"
     done
+  ''
+  # desktopToDarwinBundle needs all ten macOS icon sizes; the .ico only has
+  # 16, 24, 32, 48 and 256, so make the others from the 256 one
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    for size in 16 32 128 256 512; do
+      for scale in 1 2; do
+        dir=''${size}x''${size}
+        [[ $scale == 2 ]] && dir+=@2
+        [[ -e $out/share/icons/hicolor/$dir/apps/bstone.png ]] && continue
+        px=$((size * scale))
+        filter=()
+        if ((px > 256)); then filter=(-filter point); fi
+        mkdir -p $out/share/icons/hicolor/$dir/apps
+        magick $out/share/icons/hicolor/256x256/apps/bstone.png "''${filter[@]}" -resize ''${px}x''${px} \
+          $out/share/icons/hicolor/$dir/apps/bstone.png
+      done
+    done
   '';
 
+  # SDL does not find MoltenVK on its own, and the OpenGL shaders fail on macOS.
+  # bstone sizes its picture in points, which is wrong on Retina displays;
+  # drop SDL_VIDEO_HIGHDPI_DISABLED once a release has upstream's SDL3 port.
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    wrapProgram $out/bin/bstone \
+      --set-default SDL_VULKAN_LIBRARY ${moltenvk}/lib/libMoltenVK.dylib \
+      --set-default SDL_VIDEO_HIGHDPI_DISABLED 1
+  '';
+
   doInstallCheck = true;
 
   nativeInstallCheckInputs = [
@@ -107,6 +145,13 @@
 
   meta = {
     description = "Unofficial source port for the Blake Stone series";
+    longDescription = ''
+      BStone needs the data files of Blake Stone: Aliens of Gold or Planet
+      Strike (shareware or full version). Put them in
+      ~/.local/share/bibendovsky/bstone on Linux or
+      ~/Library/Application Support/bibendovsky/bstone on macOS, where the
+      desktop entry and BStone.app find them, or pass --data_dir.
+    '';
     homepage = "https://bibendovsky.github.io/bstone";
     changelog = "https://github.com/bibendovsky/bstone/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license =
@@ -115,7 +160,10 @@
         gpl2Plus
         mit
       ];
-    maintainers = with lib.maintainers; [ keenanweaver ];
+    maintainers = with lib.maintainers; [
+      iedame
+      keenanweaver
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "bstone";
   };
```
