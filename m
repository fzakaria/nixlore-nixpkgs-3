From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opensurge: add app bundle on darwin
Date: Wed, 30 Dec 2026 02:42:52 +0000
Message-ID: <609249.patch.2d4c6a103699@nixpkgs.nixlore.dev>
In-Reply-To: <609249@nixpkgs.nixlore.dev>
References: <609249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609249/commits/2d4c6a1036998673c41417ce1ca7762c2141b1e7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/op/opensurge/package.nix | 42 ++++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opensurge/package.nix b/pkgs/by-name/op/opensurge/package.nix
index d1f805f9d43a..571c750c2e8a 100644
--- a/pkgs/by-name/op/opensurge/package.nix
+++ b/pkgs/by-name/op/opensurge/package.nix
@@ -8,9 +8,12 @@
   libglvnd,
   surgescript,
   physfs,
+  libicns,
   libx11,
+  makeWrapper,
   versionCheckHook,
   nix-update-script,
+  writeText,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,9 +27,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-gTJaP2sW8dTOxcd+gjYEDW01SEBSXv9gEg0+1xCqmlk=";
   };
 
+  # Don't replace the Dock icon with the tiny window icon
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/core/video.c \
+      --replace-fail '    set_display_icon(display);' ""
+  '';
+
   nativeBuildInputs = [
     cmake
     ninja
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libicns
+    makeWrapper
   ];
 
   buildInputs = [
@@ -38,13 +51,40 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DGAME_BINDIR=${placeholder "out"}/bin"
+    "-DGAME_BINDIR=${placeholder "out"}/${
+      if stdenv.hostPlatform.isDarwin then "Applications/OpenSurge.app/Contents/MacOS" else "bin"
+    }"
     "-DDESKTOP_ICON_PATH=${placeholder "out"}/share/pixmaps"
     "-DDESKTOP_METAINFO_PATH=${placeholder "out"}/share/metainfo"
     "-DDESKTOP_ENTRY_PATH=${placeholder "out"}/share/applications"
     "-DWANT_BUILD_DATE=OFF"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # On macOS, the game only looks for its data in the app bundle
+    "-DGAME_DATADIR=${placeholder "out"}/Applications/OpenSurge.app/Contents/Resources"
   ];
 
+  postInstall =
+    let
+      infoPlist = writeText "Info.plist" (
+        lib.generators.toPlist { escape = true; } {
+          CFBundleExecutable = "opensurge";
+          CFBundleIconFile = "opensurge.icns";
+          CFBundleIdentifier = "org.opensurge2d.OpenSurge";
+          CFBundleName = "Open Surge";
+          CFBundlePackageType = "APPL";
+          CFBundleShortVersionString = finalAttrs.version;
+          CFBundleVersion = finalAttrs.version;
+        }
+      );
+    in
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      app=$out/Applications/OpenSurge.app
+      install -Dm644 ${infoPlist} $app/Contents/Info.plist
+      png2icns $app/Contents/Resources/opensurge.icns ../src/misc/icon{128,256}.png
+      makeWrapper $app/Contents/MacOS/opensurge $out/bin/opensurge
+    '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   # Darwin fails with "Critical error: required built-in appearance SystemAppearance not found"
   doInstallCheck = !stdenv.hostPlatform.isDarwin;
