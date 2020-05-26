From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-media-sdk references gcc
Date: Tue, 26 May 2020 15:40:20 +0000
Message-ID: <88939.c634105046@nixpkgs.nixlore.dev>
In-Reply-To: <88939@nixpkgs.nixlore.dev>
References: <88939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88939#issuecomment-634105046
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a quick attempt at splitting the output, but it didn't work out very well. I'll have a further look this weekend.

## Patch
```patch
diff --git a/pkgs/development/libraries/intel-media-sdk/default.nix b/pkgs/development/libraries/intel-media-sdk/default.nix
index 411cc227b30..b48e642e4e5 100644
--- a/pkgs/development/libraries/intel-media-sdk/default.nix
+++ b/pkgs/development/libraries/intel-media-sdk/default.nix
@@ -11,12 +11,16 @@ stdenv.mkDerivation rec {
     sha256 = "1p13b4abslq31pbgqf0bzs2ixns85yfdsm94326h2vcg0q7hqc24";
   };
 
+  outputs = [ "out" "samples" ];
+
   # patchelf is needed for binaries in $out/share/samples
   nativeBuildInputs = [ autoPatchelfHook cmake pkgconfig ];
   buildInputs = [
     libdrm libva libpciaccess libX11 libXau libXdmcp libpthreadstubs
   ];
 
+  cmakeFlags = [ "-DCMAKE_INSTALL_DATADIR=${placeholder "samples"}/share/${pname}" ];
+
   enableParallelBuild = true;
 
   meta = with stdenv.lib; {
```

## Result
```
cycle detected in the references of '/nix/store/1qa1znjq4a201a0752n50hgnfxkpcykc-intel-media-sdk-20.1.1-samples' from '/nix/store/y1apff4d5l4j3zb0cx38dgb6vdq8h9gk-intel-media-sdk-20.1.1'
```
