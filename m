From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs: providing ImageMagick support
Date: Mon, 07 Oct 2019 15:31:34 +0000
Message-ID: <70631.c539070404@nixpkgs.nixlore.dev>
In-Reply-To: <70631@nixpkgs.nixlore.dev>
References: <70631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70631#issuecomment-539070404
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Please say a word.

Should I include `--with-imagemagic` and extend Emacs with real Imagemagic support.
Since it would grow the closure, but really enable ImageMagic and extend, improve image and preview support in Emacs.

I made a diff between nix-store closures.

In common they would deduplicate:
```
cairo
fontconfig
freetype
gdk
glib
glibc
libICE
libjpeg
libpng
librsvg
libSM
libtiff
libX11
libXext
libxml2
zlib
```

And list of what is new to Emacs closure from ImageMagic:
```
bzip2
coreutils
djvulibre
fftw
gcc
ilmbase
imagemagick
lcms2
libde265
libwebp
libXt
openexr
openjpeg
xz
```

_(also why is `gcc` there, probably should be looked into)_

It seems like it would add ~50-150 MB. 

What you would say, powerful by default (include in `withX`), or customizable (`withImageMagic`).
