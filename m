From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rapidraw: 1.7.3 -> 1.7.5
Date: Mon, 28 Dec 2026 10:00:13 +0000
Message-ID: <604608.c8146560265@nixpkgs.nixlore.dev>
In-Reply-To: <604608@nixpkgs.nixlore.dev>
References: <604608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604608#issuecomment-8146560265
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228100013.TZg41IxkZyg1uBFcKuADu0xbROM90tYYWrXnzGovEBs@z>

@taciturnaxolotl I updated the PR to include the 1.7.5 update. I see that they also added webgpu libs for aarch64 darwin. Is the following patch the correct way to add support for this?

```patch
diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 7f328d25aa0e..adabc9590db9 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -59,6 +59,10 @@ let
       }
       .${arch};
   };
+  webgpuPluginDarwin = fetchurl {
+    url = "https://huggingface.co/CyberTimon/RapidRAW-Models/resolve/16c1e0f0a03839bfba2fae0553400440500df561/onnxruntimes-v1.24.4/libonnxruntime-providers-webgpu-macos-aarch64.dylib";
+    hash = "sha256-WlLrqjVszuHjzhFXk0ZoOVceqQa0s3y8aK71efRGR5I=";
+  };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rapidraw";
@@ -178,6 +182,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       # The app also dlopen()s libonnxruntime.dylib at a hardcoded path inside the bundle
       mkdir -p "$out/Applications/RapidRAW.app/Contents/Resources/resources"
       ln -sf ${onnxruntime}/lib/libonnxruntime.dylib "$out/Applications/RapidRAW.app/Contents/Resources/resources/libonnxruntime.dylib"
+      # Install vendored webgpu plugin
+      install -Dm755 ${webgpuPluginDarwin} $out/lib/RapidRAW/resources/libonnxruntime_providers_webgpu.dylib
+      patchelf --set-rpath ${lib.makeLibraryPath [ stdenv.cc.cc.lib ]} \
+        $out/lib/RapidRAW/resources/libonnxruntime_providers_webgpu.dylib
     '';
 
   postFixup =
```
