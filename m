From: "colinramsay" <colinramsay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Thu, 28 Oct 2021 11:21:07 +0000
Message-ID: <36759.c953751281@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-953751281
X-GitHub-Login: colinramsay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get a linux application to run in the following shell:
```
{ pkgs ? import <nixpkgs> { } }:

pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    gdk_pixbuf
    glib
    epoxy
    atk
    harfbuzz
    pango
    cairo
    libselinux
    libsepol
    xorg.xorgproto
    xorg.libXft
    xorg.libXinerama
    pcre
    xorg.libX11.dev
    xorg.libX11
    flutter
    cmake
    ninja
    clang
    pkg-config
    gtk3-x11
    gtk3.dev
    util-linux
  ];

  CPATH = "${pkgs.xorg.libX11.dev}/include:${pkgs.xorg.xorgproto}/include:${pkgs.epoxy}/lib";

  LD_LIBRARY_PATH = with pkgs; pkgs.lib.makeLibraryPath [ pango epoxy gtk3 harfbuzz atk cairo gdk_pixbuf glib ];
}
```
This was built up bit by bit as it complained about various things. Unfortunately I don't know Nix well enough to contribute this back to the flutter package but it may give someone else a clue.
