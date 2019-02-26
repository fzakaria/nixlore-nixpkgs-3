From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to package gaminganywhere
Date: Tue, 26 Feb 2019 05:07:27 +0000
Message-ID: <56273.c467297110@nixpkgs.nixlore.dev>
In-Reply-To: <56273@nixpkgs.nixlore.dev>
References: <56273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56273#issuecomment-467297110
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok use no builder that seems to work better solves the xlib.h issue.

And changed lots of code like that:
```
vsource.cpp:479:27: note: suggested alternative: 'AV_PIX_FMT_YUV420P'
  if(frame->pixelformat == PIX_FMT_YUV420P) {
                           ^~~~~~~~~~~~~~~  
```

But now I am stuck here:
```
ga-liveserver.h:24:10: fatal error: liveMedia.hh: No such file or directory
 #include "liveMedia.hh"
          ^~~~~~~~~~~~~~
```

installed it with that:
```
{ stdenv, lib, fetchurl, libX11, gnutar, gzip, gnumake, gcc, coreutils, gawk, gnused, gnugrep, ffmpeg, pkgconfig, SDL2_ttf, SDL2, alsaLib, libXext, libXtst, x264, libXi, live555}:
with lib;
stdenv.mkDerivation rec {
...
  buildInputs = [libX11.dev SDL2_ttf SDL2.dev ffmpeg.dev gnutar gzip gnumake gcc coreutils gawk gnused gnugrep pkgconfig alsaLib.dev libXext.dev libXtst x264 libXi.dev live555];
```
the livemedia.hh is in the live555 package included but nix don't fixe the environment that this include works.
