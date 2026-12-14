From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.waveform: 1.8.1 -> 1.9.1
Date: Mon, 14 Dec 2026 05:58:22 +0000
Message-ID: <602196.patch.05fb1e17ce18@nixpkgs.nixlore.dev>
In-Reply-To: <602196@nixpkgs.nixlore.dev>
References: <602196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602196/commits/05fb1e17ce1830dde3d88218579aea9b0dffa334
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio/plugins/waveform/package.nix   | 26 ++++++-------------
 1 file changed, 8 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/waveform/package.nix b/pkgs/applications/video/obs-studio/plugins/waveform/package.nix
index 70eaee598280..8d9bf733da1a 100644
--- a/pkgs/applications/video/obs-studio/plugins/waveform/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/waveform/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "waveform";
-  version = "1.8.1";
+  version = "1.9.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -21,33 +21,24 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "phandasm";
     repo = "waveform";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bg1n1yV4JzNFEXFNayNa1exsSZhmRJ0RLHDjLWmqGZE=";
+    hash = "sha256-kSOny91aqR5smge3DjuzbR5zaHNwaaJNWg8DJkYv6K0=";
   };
 
-  postPatch = ''
-    substituteInPlace \
-      src/source.hpp src/source.cpp src/source_generic.cpp \
-      src/source_avx2.cpp src/source_avx.cpp \
-      --replace-fail circlebuf deque
-  '';
-
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
 
-  postFixup = ''
-    mkdir -p $out/lib $out/share/obs/obs-plugins
-    mv $out/${finalAttrs.pname}/bin/64bit $out/lib/obs-plugins
-    mv $out/${finalAttrs.pname}/data $out/share/obs/obs-plugins/${finalAttrs.pname}
-    rm -rf $out/${finalAttrs.pname}
-  '';
-
   buildInputs = [
     obs-studio
     fftwFloat
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "PACKAGED_INSTALL" true)
+    (lib.cmakeBool "ENABLE_X86_SIMD" stdenv.hostPlatform.isx86_64)
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -58,7 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl3;
-    # Hard coded x86_64 support
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
 })
