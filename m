From: "Oleksandr Usov" <a.s.usov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbittorrent: trim -nox runtime closure to exclude Qt Declarative and QtSvg
Date: Sat, 19 Dec 2026 18:41:49 +0000
Message-ID: <604755.patch.d1250bd6cc9e@nixpkgs.nixlore.dev>
In-Reply-To: <604755@nixpkgs.nixlore.dev>
References: <604755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604755/commits/d1250bd6cc9e8fae71bdbf1b4b18ca619540b5e8
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbittorrent/package.nix | 42 ++++++++++++++++++++-----
 1 file changed, 35 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
index a34478e25eb2..6cd1761fbfe4 100644
--- a/pkgs/by-name/qb/qbittorrent/package.nix
+++ b/pkgs/by-name/qb/qbittorrent/package.nix
@@ -6,6 +6,7 @@
   guiSupport ? true,
   lib,
   libtorrent-rasterbar,
+  makeWrapper,
   nix-update-script,
   openssl,
   pkg-config,
@@ -33,19 +34,19 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-    wrapGAppsHook3
-    qt6.wrapQtAppsHook
-  ];
+    qt6.qttools
+  ]
+  ++ lib.optional guiSupport wrapGAppsHook3
+  ++ (if guiSupport || !stdenv.hostPlatform.isLinux then [ qt6.wrapQtAppsHook ] else [ makeWrapper ]);
 
   buildInputs = [
     boost
     libtorrent-rasterbar
     openssl
     qt6.qtbase
-    qt6.qtsvg
-    qt6.qttools
     zlib
   ]
+  ++ lib.optional guiSupport qt6.qtsvg
   ++ lib.optionals guiSupport [ dbus ]
   ++ lib.optionals (guiSupport && stdenv.hostPlatform.isLinux) [ qt6.qtwayland ]
   ++ lib.optionals trackerSearch [ python3 ];
@@ -60,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!webuiSupport) [ "-DWEBUI=OFF" ];
 
-  qtWrapperArgs = lib.optionals trackerSearch [
+  qtWrapperArgs = lib.optionals (guiSupport && trackerSearch) [
     "--prefix"
     "PATH"
     ":"
@@ -68,6 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   dontWrapGApps = true;
+  # Run the selected wrapper explicitly in postFixup below.
+  dontWrapQtApps = true;
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     APP_NAME=qbittorrent${lib.optionalString (!guiSupport) "-nox"}
@@ -76,10 +79,34 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper $out/{Applications/$APP_NAME.app/Contents/MacOS,bin}/$APP_NAME
   '';
 
-  preFixup = ''
+  preFixup = lib.optionalString guiSupport ''
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
+  postFixup =
+    if guiSupport || !stdenv.hostPlatform.isLinux then
+      ''
+        unset dontWrapQtApps
+        wrapQtAppsHook
+      ''
+    else
+      ''
+        wrapProgram $out/bin/qbittorrent-nox \
+          ${lib.escapeShellArgs (
+            [
+              "--set"
+              "QT_PLUGIN_PATH"
+              "${qt6.qtbase}/lib/qt-6/plugins"
+            ]
+            ++ lib.optionals trackerSearch [
+              "--prefix"
+              "PATH"
+              ":"
+              (lib.makeBinPath [ python3 ])
+            ]
+          )}
+      '';
+
   passthru = {
     updateScript = nix-update-script { extraArgs = [ "--version-regex=release-(.*)" ]; };
     tests.testService = nixosTests.qbittorrent;
@@ -99,6 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       Anton-Latukha
       kashw2
+      usovalx
     ];
     mainProgram = "qbittorrent" + lib.optionalString (!guiSupport) "-nox";
   };
