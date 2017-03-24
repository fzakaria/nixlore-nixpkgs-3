From: "Eric Litak" <elitak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libav: added pulseaudioSupport option
Date: Fri, 24 Mar 2017 14:52:46 +0000
Message-ID: <24291.patch.16b93b19d3d0@nixpkgs.nixlore.dev>
In-Reply-To: <24291@nixpkgs.nixlore.dev>
References: <24291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24291/commits/16b93b19d3d0f23b522e3fc651007b1f60038c16
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libav/default.nix | 25 +++++++++++---------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/libav/default.nix b/pkgs/development/libraries/libav/default.nix
index 6d81a284040c..61e415207b6e 100644
--- a/pkgs/development/libraries/libav/default.nix
+++ b/pkgs/development/libraries/libav/default.nix
@@ -1,15 +1,16 @@
 { stdenv, fetchurl, pkgconfig, yasm, bzip2, zlib, perl
-, mp3Support    ? true,   lame      ? null
-, speexSupport  ? true,   speex     ? null
-, theoraSupport ? true,   libtheora ? null
-, vorbisSupport ? true,   libvorbis ? null
-, vpxSupport    ? true,   libvpx    ? null
-, x264Support   ? false,  x264      ? null
-, xvidSupport   ? true,   xvidcore  ? null
-, faacSupport   ? false,  faac      ? null
-, vaapiSupport  ? true,   libva     ? null
-, vdpauSupport  ? true,   libvdpau  ? null
-, freetypeSupport ? true, freetype  ? null # it's small and almost everywhere
+, mp3Support        ? true,  lame          ? null
+, speexSupport      ? true,  speex         ? null
+, theoraSupport     ? true,  libtheora     ? null
+, vorbisSupport     ? true,  libvorbis     ? null
+, vpxSupport        ? true,  libvpx        ? null
+, x264Support       ? false, x264          ? null
+, xvidSupport       ? true,  xvidcore      ? null
+, faacSupport       ? false, faac          ? null
+, vaapiSupport      ? true,  libva         ? null
+, vdpauSupport      ? true,  libvdpau      ? null
+, freetypeSupport   ? true,  freetype      ? null # it's small and almost everywhere
+, pulseaudioSupport ? true,  libpulseaudio ? null
 , SDL # only for avplay in $bin, adds nontrivial closure to it
 , enableGPL ? true # ToDo: some additional default stuff may need GPL
 , enableUnfree ? faacSupport
@@ -67,6 +68,7 @@ let
       ++ optional vaapiSupport "--enable-vaapi"
       ++ optional vdpauSupport "--enable-vdpau"
       ++ optional freetypeSupport "--enable-libfreetype"
+      ++ optional pulseaudioSupport "--enable-libpulse"
       ;
 
     buildInputs = [ pkgconfig lame yasm zlib bzip2 SDL ]
@@ -82,6 +84,7 @@ let
       ++ optional vaapiSupport libva
       ++ optional vdpauSupport libvdpau
       ++ optional freetypeSupport freetype
+      ++ optional pulseaudioSupport libpulseaudio
       ;
 
     enableParallelBuilding = true;
