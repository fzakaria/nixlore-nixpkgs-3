From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-media-sdk references gcc
Date: Tue, 26 May 2020 16:56:18 +0000
Message-ID: <88939.c634148742@nixpkgs.nixlore.dev>
In-Reply-To: <88939@nixpkgs.nixlore.dev>
References: <88939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88939#issuecomment-634148742
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW Why did you use `autopatchelfHook`? It seems the samples are build from source... I _think_ you've meant to `strip` them? That would have had to be done with:

```patch
diff --git i/pkgs/development/libraries/intel-media-sdk/default.nix w/pkgs/development/libraries/intel-media-sdk/default.nix
index 411cc227b30..6e34ee063b4 100644
--- i/pkgs/development/libraries/intel-media-sdk/default.nix
+++ w/pkgs/development/libraries/intel-media-sdk/default.nix
@@ -11,12 +11,21 @@ stdenv.mkDerivation rec {
     sha256 = "1p13b4abslq31pbgqf0bzs2ixns85yfdsm94326h2vcg0q7hqc24";
   };
 
-  # patchelf is needed for binaries in $out/share/samples
-  nativeBuildInputs = [ autoPatchelfHook cmake pkgconfig ];
+  outputs = [ "out" "samples" ];
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+
   buildInputs = [
     libdrm libva libpciaccess libX11 libXau libXdmcp libpthreadstubs
   ];
 
+  cmakeFlags = [ "-DCMAKE_INSTALL_DATADIR=${placeholder "samples"}/share/${pname}" ];
+
+  # Otherwise these binaries reference gcc
+  stripDebugList = [
+    "${placeholder "samples"}/share/${pname}"
+  ];
+
   enableParallelBuild = true;
 
   meta = with stdenv.lib; {
```

But this also fails with the same error:

```
cycle detected in the references of '/nix/store/1qa1znjq4a201a0752n50hgnfxkpcykc-intel-media-sdk-20.1.1-samples' from '/nix/store/y1apff4d5l4j3zb0cx38dgb6vdq8h9gk-intel-media-sdk-20.1.1'
```

Which is super [annoying](https://discourse.nixos.org/t/could-weve-implemented-multi-output-packages-better/6597).

Anyway I think we should leave off the samples:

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
