From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liferea: 2.0.4 -> 2.0.6
Date: Tue, 29 Dec 2026 06:54:56 +0000
Message-ID: <608829.patch.4d909b264ec4@nixpkgs.nixlore.dev>
In-Reply-To: <608829@nixpkgs.nixlore.dev>
References: <608829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608829/commits/4d909b264ec4738796135d8077346920ec6de0f4
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://codeberg.org/lwindolf/liferea/releases/tag/v2.0.6
---
 pkgs/by-name/li/liferea/package.nix | 28 +++++++++++++---------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/li/liferea/package.nix b/pkgs/by-name/li/liferea/package.nix
index 65b7a810cf8d..8bf64995e17f 100644
--- a/pkgs/by-name/li/liferea/package.nix
+++ b/pkgs/by-name/li/liferea/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromCodeberg,
   pkg-config,
   intltool,
   meson,
@@ -27,18 +27,23 @@
   libsecret,
   gobject-introspection,
   glib-networking,
-  gitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "liferea";
-  version = "2.0.4";
+  version = "2.0.6";
 
-  src = fetchurl {
-    url = "https://github.com/lwindolf/${pname}/releases/download/v${version}/${pname}-${version}.tar.xz";
-    hash = "sha256-2onsqFod4wcVgRGsK9n0gTXFDAf8NyuQSpqGYmYrN1U=";
+  src = fetchFromCodeberg {
+    owner = "lwindolf";
+    repo = "liferea";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yIUVuEhQorEs/GyG2DV/oI5FAsK+J2PAMcluN1naF1E=";
   };
 
+  postPatch = ''
+    patchShebangs .
+  '';
+
   nativeBuildInputs = [
     desktop-file-utils
     wrapGAppsHook4
@@ -75,18 +80,11 @@ stdenv.mkDerivation rec {
     gst-plugins-bad
   ]);
 
-  enableParallelBuilding = true;
-
   postFixup = ''
     buildPythonPath ${python3Packages.requests}
     patchPythonScript $out/lib/liferea/plugins/download-manager.py
   '';
 
-  passthru.updateScript = gitUpdater {
-    url = "https://github.com/lwindolf/${pname}";
-    rev-prefix = "v";
-  };
-
   meta = {
     description = "GTK-based news feed aggregator";
     homepage = "http://lzone.de/liferea/";
@@ -104,4 +102,4 @@ stdenv.mkDerivation rec {
       browse through their items, and show their contents.
     '';
   };
-}
+})
