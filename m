From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helm: fix build
Date: Fri, 29 Nov 2019 07:40:32 +0000
Message-ID: <74596.patch.9f11fcba1983@nixpkgs.nixlore.dev>
In-Reply-To: <74596@nixpkgs.nixlore.dev>
References: <74596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74596/commits/9f11fcba19835bae793ad3167c92799f197cee96
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/helm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/helm/default.nix b/pkgs/applications/audio/helm/default.nix
index 64de722afe9e..84cf8ffc3bc8 100644
--- a/pkgs/applications/audio/helm/default.nix
+++ b/pkgs/applications/audio/helm/default.nix
@@ -1,5 +1,5 @@
-  { stdenv, fetchFromGitHub , xorg, freetype, alsaLib, curl, libjack2
-  , lv2, pkgconfig, libGLU_combined }:
+{ stdenv, fetchFromGitHub , xorg, libGL, freetype, alsaLib, curl, libjack2
+, lv2, pkgconfig, libGLU_combined }:
 
   stdenv.mkDerivation {
   version = "0.9.0";
@@ -14,7 +14,7 @@
 
   buildInputs = [
     xorg.libX11 xorg.libXcomposite xorg.libXcursor xorg.libXext
-    xorg.libXinerama xorg.libXrender xorg.libXrandr
+    xorg.libXinerama xorg.libXrender xorg.libXrandr libGL
     freetype alsaLib curl libjack2 pkgconfig libGLU_combined lv2
   ];
 
