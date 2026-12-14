From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.waveform: 1.8.1 -> 1.9.1
Date: Mon, 14 Dec 2026 10:31:17 +0000
Message-ID: <602196.r6328800786@nixpkgs.nixlore.dev>
In-Reply-To: <602196@nixpkgs.nixlore.dev>
References: <602196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602196#pullrequestreview-6328800786
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

LGTM, but we can also enable on aarch64 and drop postFixup with those changes:
Tested on aarch64-linux and it produces the same layout and loads.

```diff
--- a/pkgs/applications/video/obs-studio/plugins/waveform/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/waveform/package.nix
@@ -29,18 +29,16 @@ stdenv.mkDerivation (finalAttrs: {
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
@@ -51,7 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
       mistyttm
     ];
     license = lib.licenses.gpl3;
-    # Hard coded x86_64 support
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
   };
 })
```
