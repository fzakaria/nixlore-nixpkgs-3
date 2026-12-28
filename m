From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] feather-tk: 0.4.0 -> 0.21.0
Date: Mon, 28 Dec 2026 00:55:37 +0000
Message-ID: <608285.patch.527b80889c79@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/527b80889c79cc6cfc32c47bd6c1c18058e6f56e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feather-tk/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fe/feather-tk/package.nix b/pkgs/by-name/fe/feather-tk/package.nix
index 7c49fba59346..06b6259b10bd 100644
--- a/pkgs/by-name/fe/feather-tk/package.nix
+++ b/pkgs/by-name/fe/feather-tk/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pkg-config,
   python3,
+
   freetype,
   glfw,
   gtk3,
@@ -14,8 +15,10 @@
   nativefiledialog-extended,
   nlohmann_json,
   plutovg,
+  sdl3,
   xvfb-run,
   zlib,
+
   python3Packages ? null,
   enableNFD ? true,
   enablePython ? false,
@@ -26,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "feather-tk";
-  version = "0.4.0";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "grizzlypeak3d";
     repo = "feather-tk";
     tag = finalAttrs.version;
-    hash = "sha256-hcV99y14o3YFUtKDLEKaR7MxBB3pBdd3sferrYvtvYw=";
+    hash = "sha256-OwRFzfbs8pG0i0E3aAc6SddMpOUCfS9wJJE0Ilj0lD8=";
   };
 
   nativeBuildInputs = [
@@ -44,12 +47,13 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     freetype
     glfw
+    libGL
+    libpng
     lunasvg
-    plutovg
     nlohmann_json
-    libpng
+    plutovg
+    sdl3
     zlib
-    libGL
   ]
   ++ lib.optionals enableNFD [
     nativefiledialog-extended
