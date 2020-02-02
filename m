From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: use waf from distribution and wafHook helper
Date: Sun, 02 Feb 2020 19:15:49 +0000
Message-ID: <79108.c581167066@nixpkgs.nixlore.dev>
In-Reply-To: <79108@nixpkgs.nixlore.dev>
References: <79108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79108#issuecomment-581167066
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's building just fine as far as I can tell, and I see the correct configure flags being passed into `mpv`:
```
λ brh nixpkgs →  $(nix-build -A mpv)/bin/mpv --help
...
configuring
copying waf to ./waf...
configure flags: --prefix=/nix/store/8smczmb9g47mlpa44dll9ib14k2dym58-mpv-0.32.0 --enable-libmpv-shared --enable-manpage-build --disable-libmpv-static --disable-static-build --disable-build-date --disable-macos-cocoa-cb --disable-libarchive --disable-cdda --enable-dvdnav --enable-openal --enable-libsmbclient --enable-sdl2 --enable-sndio --enable-vaapi --enable-wayland --enable-dvbin configure
Setting top to                           : /build/source
...

Usage:   mpv [options] [url|path/]filename

Basic options:
 --start=<time>    seek to given (percent, seconds, or hh:mm:ss) position
 --no-audio        do not play sound
 --no-video        do not play video
 --fs              fullscreen playback
 --sub-file=<file> specify subtitle file to use
 --playlist=<file> specify playlist file

 --list-options    list all mpv options
 --h=<string>      print options which contain the given string in their name
```
