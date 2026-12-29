From: "taciturnaxolotl" <taciturnaxolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rapidraw: 1.7.3 -> 1.7.5
Date: Tue, 29 Dec 2026 03:38:35 +0000
Message-ID: <604608.c8173213849@nixpkgs.nixlore.dev>
In-Reply-To: <604608@nixpkgs.nixlore.dev>
References: <604608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604608#issuecomment-8173213849
X-GitHub-Login: taciturnaxolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229033835.WR7R6cAZB9iOPmrtr26hXcM-Ve6ZZ0OQrez8lrMa12c@z>

I think we could do it a bit more simply with a table!

```diff
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -48,16 +48,20 @@
 }:
 
 let
+  inherit (stdenv.hostPlatform) system;
+  os = if stdenv.hostPlatform.isDarwin then "macos" else "linux";
   arch = stdenv.hostPlatform.parsed.cpu.name;
+  ext = stdenv.hostPlatform.extensions.sharedLibrary;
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
+      .${system};
   };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -178,6 +182,7 @@
       # The app also dlopen()s libonnxruntime.dylib at a hardcoded path inside the bundle
       mkdir -p "$out/Applications/RapidRAW.app/Contents/Resources/resources"
       ln -sf ${onnxruntime}/lib/libonnxruntime.dylib "$out/Applications/RapidRAW.app/Contents/Resources/resources/libonnxruntime.dylib"
+      ln -s ${webgpuPlugin} "$out/Applications/RapidRAW.app/Contents/Resources/resources/libonnxruntime_providers_webgpu.dylib"
     '';
 
   postFixup =
@@ -201,7 +206,7 @@
     license = lib.licenses.agpl3Only;
     sourceProvenance = with lib.sourceTypes; [
       fromSource
-      binaryNativeCode # WebGPU plugin for linux
+      binaryNativeCode # WebGPU plugin
     ];
     mainProgram = "rapidraw";
     maintainers = with lib.maintainers; [
```
