From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] retroarch-bare: add darwin support
Date: Tue, 29 Dec 2026 02:12:56 +0000
Message-ID: <608778.patch.1d7b2f968603@nixpkgs.nixlore.dev>
In-Reply-To: <608778@nixpkgs.nixlore.dev>
References: <608778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608778/commits/1d7b2f9686030eefa28f8e4d985ddfaf74144fe2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229021256.LnWEagEzEs0ex7pwq3CzcXGBDghtVACIApYrj1cVxMI@z>

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/re/retroarch-bare/package.nix | 62 ++++++++++++++++++----
 pkgs/by-name/re/retroarch-bare/wrapper.nix |  6 +++
 2 files changed, 59 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index bb4542b0164c..e42a5c8d60c2 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -19,6 +19,7 @@
   libxxf86vm,
   makeBinaryWrapper,
   mbedtls,
+  moltenvk,
   libgbm,
   nixosTests,
   nvidia_cg_toolkit,
@@ -63,19 +64,36 @@ stdenv.mkDerivation (finalAttrs: {
     rev = "a72a6593f26797a26a8e8c157d4a72d845364719";
   };
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Prebuilt, installPhase adds the one from nixpkgs instead
+    rm -r pkg/apple/Frameworks/MoltenVK.xcframework
+
+    # Upstream's app defaults to Vulkan too, but only when Metal is enabled
+    substituteInPlace configuration.c \
+      --replace-fail '#if defined(HAVE_METAL)' '#if defined(HAVE_METAL) || defined(HAVE_VULKAN)'
+
+    substituteInPlace pkg/apple/OSX/Info_Metal.plist \
+      --replace-fail '<key>CFBundleIdentifier</key>' \
+        '<key>CFBundleIconFile</key><string>retroarch</string><key>CFBundleIdentifier</key>'
+  '';
+
   nativeBuildInputs = [
     pkg-config
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     qt6.wrapQtAppsHook
     wrapGAppsHook3
   ]
   ++ lib.optional withWayland wayland
-  ++ lib.optional (runtimeLibs != [ ]) makeBinaryWrapper;
+  ++ lib.optional (runtimeLibs != [ ] || stdenv.hostPlatform.isDarwin) makeBinaryWrapper;
 
   buildInputs = [
     ffmpeg_7
     freetype
-    libGL
     mbedtls
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    libGL
     python3
     qt6.qtbase
     SDL2
@@ -114,8 +132,38 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-dbus"
     "--enable-egl"
     "--enable-kms"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Needs the Metal compiler of Xcode
+    "--disable-metal"
+    "--disable-qt"
+    "--disable-sdl"
+    "--disable-sdl2"
+  ];
+
+  # The linker already signs the binary, sigtool can't sign bundles
+  makeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "MACOS_LEGACY=1"
+    "MINVERFLAGS=-mmacosx-version-min=${stdenv.hostPlatform.darwinMinVersion}"
   ];
 
+  buildFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "bundle" ];
+
+  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r RetroArch.app $out/Applications
+    install -Dm644 media/retroarch.icns -t $out/Applications/RetroArch.app/Contents/Resources
+    # Some cores load it by name too, from the rpath of RetroArch
+    mkdir $out/Applications/RetroArch.app/Contents/Frameworks
+    ln -s ${lib.getLib moltenvk}/lib/libMoltenVK.dylib \
+      $out/Applications/RetroArch.app/Contents/Frameworks/MoltenVK
+    makeWrapper $out/Applications/RetroArch.app/Contents/MacOS/RetroArch $out/bin/retroarch
+
+    runHook postInstall
+  '';
+
   postInstall =
     lib.optionalString (runtimeLibs != [ ]) ''
       wrapProgram $out/bin/retroarch \
@@ -125,12 +173,12 @@ stdenv.mkDerivation (finalAttrs: {
       wrapProgram $out/bin/retroarch-cg2glsl \
         --prefix PATH ':' ${lib.makeBinPath [ nvidia_cg_toolkit ]}
     ''
-    + ''
+    + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
       mkdir -p $out/share/icons/hicolor/scalable
       mv $out/share/{pixmaps,icons/hicolor/scalable/apps}
     '';
 
-  preFixup = lib.optionalString (!enableNvidiaCgToolkit) ''
+  preFixup = lib.optionalString (!enableNvidiaCgToolkit && !stdenv.hostPlatform.isDarwin) ''
     rm $out/bin/retroarch-cg2glsl
     rm $out/share/man/man6/retroarch-cg2glsl.6*
   '';
@@ -156,6 +204,7 @@ stdenv.mkDerivation (finalAttrs: {
           libretro
           makeBinaryWrapper
           retroarch-bare
+          stdenv
           symlinkJoin
           writeText
           cores
@@ -180,10 +229,5 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     teams = [ lib.teams.libretro ];
     mainProgram = "retroarch";
-    # If you want to (re)-add support for macOS, see:
-    # https://docs.libretro.com/development/retroarch/compilation/osx/
-    # and
-    # https://github.com/libretro/RetroArch/blob/71eb74d256cb4dc5b8b43991aec74980547c5069/.gitlab-ci.yml#L330
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
diff --git a/pkgs/by-name/re/retroarch-bare/wrapper.nix b/pkgs/by-name/re/retroarch-bare/wrapper.nix
index 3cd3b351f649..c4b195b70bd3 100644
--- a/pkgs/by-name/re/retroarch-bare/wrapper.nix
+++ b/pkgs/by-name/re/retroarch-bare/wrapper.nix
@@ -3,6 +3,7 @@
   libretro,
   makeBinaryWrapper,
   retroarch-bare,
+  stdenv,
   symlinkJoin,
   writeText,
   cores ? [ ],
@@ -48,6 +49,11 @@ symlinkJoin {
       --subst-var-by retroarch "$out"
     wrapProgram $out/bin/retroarch \
       --add-flags "--appendconfig=$out/share/retroarch/declarative-retroarch.cfg"
+  ''
+  # Finder and Spotlight run the app directly
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    wrapProgram $out/Applications/RetroArch.app/Contents/MacOS/RetroArch \
+      --add-flags "--appendconfig=$out/share/retroarch/declarative-retroarch.cfg"
   '';
 
   meta = {
