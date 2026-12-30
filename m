From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valentina: fix FileChooser error, fix rpath
Date: Wed, 30 Dec 2026 18:12:37 +0000
Message-ID: <609520.patch.5a48b528c517@nixpkgs.nixlore.dev>
In-Reply-To: <609520@nixpkgs.nixlore.dev>
References: <609520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609520/commits/5a48b528c517f1e03959aa1bcb184e6771a02854
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valentina/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/valentina/package.nix b/pkgs/by-name/va/valentina/package.nix
index 4d9c63aeaab6..49fd3dc1704b 100644
--- a/pkgs/by-name/va/valentina/package.nix
+++ b/pkgs/by-name/va/valentina/package.nix
@@ -7,6 +7,7 @@
   fetchFromGitLab,
   qbs,
   qt6,
+  wrapGAppsHook3,
 }:
 
 let
@@ -52,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     qbs
     qt6.wrapQtAppsHook
+    wrapGAppsHook3 # required for FileChooser
   ];
 
   buildInputs = [
@@ -69,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     qbs setup-qt --settings-dir . ${qtEnv}/bin/qmake qtenv
     qbs config --settings-dir . defaultProfile qtenv
-    qbs resolve --file valentina.qbs --settings-dir . config:release qbs.installPrefix:/ \
+    qbs resolve --file valentina.qbs --settings-dir . config:release qbs.installPrefix:$out \
       modules.buildconfig.enableUnitTests:false modules.buildconfig.enableCcache:false \
       modules.buildconfig.enableRPath:false modules.buildconfig.treatWarningsAsErrors:false
 
@@ -87,13 +89,16 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    qbs install --file valentina.qbs --settings-dir . --install-root $out config:release
+    qbs install --file valentina.qbs --settings-dir . --install-root / config:release
 
     runHook postInstall
   '';
 
+  dontWrapGApps = true;
+
   preFixup = ''
-    patchelf --add-rpath $out/lib/valentina $out/bin/valentina
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    patchelf --add-rpath $out/lib/valentina $out/bin/*
   '';
 
   meta = {
