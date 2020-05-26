From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-media-sdk references gcc
Date: Tue, 26 May 2020 16:36:42 +0000
Message-ID: <88939.c634137948@nixpkgs.nixlore.dev>
In-Reply-To: <88939@nixpkgs.nixlore.dev>
References: <88939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88939#issuecomment-634137948
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting... it also happens when `autopatchelfHook` is not in the inputs.

As an alternative approach to split the outputs. This seems to work:

```patch
diff --git i/pkgs/development/libraries/intel-media-sdk/default.nix w/pkgs/development/libraries/intel-media-sdk/default.nix
index 411cc227b30..c1ac325ba46 100644
--- i/pkgs/development/libraries/intel-media-sdk/default.nix
+++ w/pkgs/development/libraries/intel-media-sdk/default.nix
@@ -11,12 +11,20 @@ stdenv.mkDerivation rec {
     sha256 = "1p13b4abslq31pbgqf0bzs2ixns85yfdsm94326h2vcg0q7hqc24";
   };
 
+  outputs = [ "out" "samples" ];
+
   # patchelf is needed for binaries in $out/share/samples
   nativeBuildInputs = [ autoPatchelfHook cmake pkgconfig ];
+
   buildInputs = [
     libdrm libva libpciaccess libX11 libXau libXdmcp libpthreadstubs
   ];
 
+  postInstall = ''
+    mkdir -p $samples/share/mfx
+    mv $out/share/mfx/samples $samples/share/mfx
+  '';
+
   enableParallelBuild = true;
 
   meta = with stdenv.lib; {
```

But I wonder: Why do we ship samples? Perhaps:

```diff
diff --git i/pkgs/development/libraries/intel-media-sdk/default.nix w/pkgs/development/libraries/intel-media-sdk/default.nix
index 411cc227b30..a35b6a3ef58 100644
--- i/pkgs/development/libraries/intel-media-sdk/default.nix
+++ w/pkgs/development/libraries/intel-media-sdk/default.nix
@@ -11,12 +11,18 @@ stdenv.mkDerivation rec {
     sha256 = "1p13b4abslq31pbgqf0bzs2ixns85yfdsm94326h2vcg0q7hqc24";
   };
 
-  # patchelf is needed for binaries in $out/share/samples
-  nativeBuildInputs = [ autoPatchelfHook cmake pkgconfig ];
+  nativeBuildInputs = [ cmake pkgconfig ];
+
   buildInputs = [
     libdrm libva libpciaccess libX11 libXau libXdmcp libpthreadstubs
   ];
 
+  cmakeFlags = [
+    # We don't need samples or tutorials
+    "-DBUILD_SAMPLES=OFF"
+    "-DBUILD_TUTORIALS=OFF"
+  ];
+
   enableParallelBuild = true;
 
   meta = with stdenv.lib; {
```
