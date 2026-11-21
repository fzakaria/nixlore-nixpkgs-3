From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] obs-studio-plugins: remove redundant `LINUX_PORTABLE` flag
Date: Sat, 21 Nov 2026 12:31:38 +0000
Message-ID: <591265.patch.f2ff5dc3f210@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/f2ff5dc3f210d924ec4414bfe15c468d41764c65
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-aitum-stream-suite/package.nix                | 1 -
 .../plugins/obs-media-controls/package.nix                    | 4 ----
 .../plugins/obs-move-transition/package.nix                   | 4 ----
 .../plugins/obs-plugin-countdown/package.nix                  | 4 ----
 .../plugins/obs-scene-as-transition/package.nix               | 4 ----
 .../plugins/obs-source-clone/package.nix                      | 1 -
 .../plugins/obs-transition-table/package.nix                  | 4 ----
 .../plugins/obs-vertical-canvas/package.nix                   | 1 -
 8 files changed, 23 deletions(-)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-aitum-stream-suite/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-aitum-stream-suite/package.nix
index 35bbef983e11..831d5947ea5f 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-aitum-stream-suite/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-aitum-stream-suite/package.nix
@@ -35,7 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
-    (lib.cmakeBool "LINUX_PORTABLE" false)
   ];
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-media-controls/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-media-controls/package.nix
index 946967a1c1a6..172441f82c4c 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-media-controls/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-media-controls/package.nix
@@ -36,10 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
-  cmakeFlags = [
-    (lib.cmakeBool "LINUX_PORTABLE" false)
-  ];
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-move-transition/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-move-transition/package.nix
index 349206ac1143..47a36c1a9545 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-move-transition/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-move-transition/package.nix
@@ -24,10 +24,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio ];
 
-  cmakeFlags = [
-    (lib.cmakeBool "LINUX_PORTABLE" false)
-  ];
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-plugin-countdown/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-plugin-countdown/package.nix
index b24993ca3591..c0ee9b09e472 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-plugin-countdown/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-plugin-countdown/package.nix
@@ -32,10 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
-  postInstall = ''
-    rm -rf "$out/obs-plugins" "$out/data"
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-scene-as-transition/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-scene-as-transition/package.nix
index ec3bc7b94425..95eca79ae4a1 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-scene-as-transition/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-scene-as-transition/package.nix
@@ -24,10 +24,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio ];
 
-  postInstall = ''
-    rm -rf $out/obs-plugins $out/data
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-source-clone/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-source-clone/package.nix
index a4d68965635e..29a3b48ddbc0 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-source-clone/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-source-clone/package.nix
@@ -27,7 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
-    (lib.cmakeBool "LINUX_PORTABLE" false)
   ];
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-transition-table/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-transition-table/package.nix
index 86f6f789a754..4306f57aa5c9 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-transition-table/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-transition-table/package.nix
@@ -39,10 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
-  cmakeFlags = [
-    (lib.cmakeBool "LINUX_PORTABLE" false)
-  ];
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-vertical-canvas/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-vertical-canvas/package.nix
index ba9d41fbee6f..e48912e78916 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-vertical-canvas/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-vertical-canvas/package.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
     (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-error=deprecated-declarations")
-    (lib.cmakeBool "LINUX_PORTABLE" false)
   ];
 
   dontWrapQtApps = true;
