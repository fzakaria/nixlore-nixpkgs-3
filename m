From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to package gaminganywhere
Date: Tue, 26 Feb 2019 01:04:09 +0000
Message-ID: <56273.c467249362@nixpkgs.nixlore.dev>
In-Reply-To: <56273@nixpkgs.nixlore.dev>
References: <56273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56273#issuecomment-467249362
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I did read today all the language specific pills about the nix language. It's a bit much but a more or less understand it's concepts.

But in the end it comes mostly done to the builder file at the moment. I got rid of all build warnings except that one:
```
ga-common.cpp:43:10: fatal error: X11/Xlib.h: No such file or directory
 #include <X11/Xlib.h>
```
Had to modify the buildInputs in the nix file:
```
buildInputs = [xlibs.libX11.dev SDL2_ttf SDL2.dev ffmpeg.dev gnutar gzip gnumake gcc coreutils gawk gnused gnugrep pkgconfig];
```
And set the path variables a bit ugly but works for the PKG_CONFIG_PATH:
```
export PKG_CONFIG_PATH=/nix/store/rmvvp7khclajwnv617w4m0r6mwji8rcc-ffmpeg-3.4.4-dev/lib/pkgconfig:/nix/store/41822jf8477cm43q2s3dsh9l1k06c7j9-SDL2-2.0.8-dev/lib/pkgconfig:/nix/store/3vxr6519dsf5k8dbd61jbjrn5pz0gv3k-SDL2_ttf-2.0.14/lib/pkgconfig

export CPLUS_INCLUDE_PATH=/nix/store/73qmcm16ykpmjvx0dni8r8yqbdiwf4bx-libX11-1.6.7-dev/include
```
Sadly I don't get it to recognize the include path for the Xlibs header file. Any ideas?
