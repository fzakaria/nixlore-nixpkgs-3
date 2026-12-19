From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rapidraw: Use prebuilt webgpu on darwin
Date: Sat, 19 Dec 2026 11:04:14 +0000
Message-ID: <604608.patch.08e717d80023@nixpkgs.nixlore.dev>
In-Reply-To: <604608@nixpkgs.nixlore.dev>
References: <604608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604608/commits/08e717d80023f4e4886789303e51fbd4f1753573
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapidraw/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 7f328d25aa0e..511babb8f407 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -48,16 +48,20 @@
 }:
 
 let
+  os = if stdenv.hostPlatform.isDarwin then "macos" else "linux";
   arch = stdenv.hostPlatform.parsed.cpu.name;
+  ext = stdenv.hostPlatform.extensions.sharedLibrary;
+
   # Use upstreams pre-build webgpu plugin, since it is not packaged in nixpkgs yet (requires packaging Dawn first)
   webgpuPlugin = fetchurl {
-    url = "https://huggingface.co/CyberTimon/RapidRAW-Models/resolve/fd3a8ffa6e67a693832eb728dfa5e4f5f27af3e8/onnxruntimes-v1.24.4/libonnxruntime-providers-webgpu-linux-${arch}.so";
+    url = "https://huggingface.co/CyberTimon/RapidRAW-Models/resolve/16c1e0f0a03839bfba2fae0553400440500df561/onnxruntimes-v1.24.4/libonnxruntime-providers-webgpu-${os}-${arch}${ext}";
     hash =
       {
-        x86_64 = "sha256-W3Ebnc7OzC0I/7M9OEffTH0kgEwtH/k6om0tEYkcmRY=";
-        aarch64 = "sha256-+IMJTmgvOFF3zB/1NgBRZtGN6oZH2us9SuDQMPD85lk=";
+        x86_64-linux = "sha256-W3Ebnc7OzC0I/7M9OEffTH0kgEwtH/k6om0tEYkcmRY=";
+        aarch64-linux = "sha256-+IMJTmgvOFF3zB/1NgBRZtGN6oZH2us9SuDQMPD85lk=";
+        aarch64-darwin = "sha256-WlLrqjVszuHjzhFXk0ZoOVceqQa0s3y8aK71efRGR5I=";
       }
-      .${arch};
+      .${stdenv.hostPlatform.system};
   };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -178,6 +182,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       # The app also dlopen()s libonnxruntime.dylib at a hardcoded path inside the bundle
       mkdir -p "$out/Applications/RapidRAW.app/Contents/Resources/resources"
       ln -sf ${onnxruntime}/lib/libonnxruntime.dylib "$out/Applications/RapidRAW.app/Contents/Resources/resources/libonnxruntime.dylib"
+      # Install vendored webgpu plugin
+      ln -s ${webgpuPlugin} $out/Applications/RapidRAW.app/Contents/Resources/resources/libonnxruntime_providers_webgpu.dylib
     '';
 
   postFixup =
@@ -201,7 +207,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.agpl3Only;
     sourceProvenance = with lib.sourceTypes; [
       fromSource
-      binaryNativeCode # WebGPU plugin for linux
+      binaryNativeCode # WebGPU plugin
     ];
     mainProgram = "rapidraw";
     maintainers = with lib.maintainers; [
