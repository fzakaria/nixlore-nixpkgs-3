From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clementine requires unfree libspotify to build
Date: Tue, 03 Apr 2018 09:48:40 +0000
Message-ID: <38315.c378193376@nixpkgs.nixlore.dev>
In-Reply-To: <38315@nixpkgs.nixlore.dev>
References: <38315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38315#issuecomment-378193376
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to fix this issue with the following patch:

``` diff
diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
index 92a33035c82..fdc1c042217 100644
--- a/pkgs/applications/audio/clementine/default.nix
+++ b/pkgs/applications/audio/clementine/default.nix
@@ -1,7 +1,8 @@
 { stdenv, fetchurl, fetchpatch, boost, cmake, chromaprint, gettext, gst_all_1, liblastfm
 , qt4, taglib, fftw, glew, qjson, sqlite, libgpod, libplist, usbmuxd, libmtp
 , libpulseaudio, gvfs, libcdio, libechonest, libspotify, pcre, projectm, protobuf
-, qca2, pkgconfig, sparsehash, config, makeWrapper, runCommand, gst_plugins }:
+, qca2, pkgconfig, sparsehash, config, makeWrapper, runCommand, gst_plugins
+}:
 
 let
   withSpotify = config.clementine.spotify or false;
@@ -95,7 +96,7 @@ let
       ./clementine-spotify-blob.patch
     ];
 
-    buildInputs = buildInputs ++ [ libspotify ];
+    buildInputs = buildInputs ++ stdenv.lib.optional (config.allowUnfree or false) libspotify;
     # Only build and install the Spotify blob
     preBuild = ''
       cd ext/clementine-spotifyblob
```

However this breaks the build with the following message:
```
Either crypto++ must be available or the non-GPL Spotify code must be available
```

I'm not sure about `librespot` as alternative as it seems to be unmaintained as well (https://github.com/plietar/librespot#unmaintained). Furthermore I'm not sure if it might cause legal issues for us if we distribute packages including such libraries (https://github.com/plietar/librespot#disclaimer)

I can have a deeper look at it tonight, but I could image two solutions:

- patch the source of the affected build accordingly to make sure no `libspotify`is needed anymore or make it truly optional
- explicitly mark `clementine` as `unfree` and use `clementineFree` as new default
