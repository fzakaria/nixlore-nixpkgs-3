From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Trilium
Date: Sun, 09 Dec 2018 02:30:10 +0000
Message-ID: <51355.c445505499@nixpkgs.nixlore.dev>
In-Reply-To: <51355@nixpkgs.nixlore.dev>
References: <51355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51355#issuecomment-445505499
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an attempt to package the electron version. It fails because trilium was packaged against glibc-2.28, and we only have 2.27 now (https://github.com/NixOS/nixpkgs/issues/46890)

```nix
{ lib, stdenv, fetchurl, p7zip
, ffmpeg
, glib
, nss
, nspr
, gtk3
, pango
, atk
, cairo
, gdk_pixbuf
, libX11
, libxcb
, libXcomposite
, libXcursor
, libXdamage
, libXext
, libXfixes
, libXi
, libXrender
, libXtst
, expat
, libuuid
, libXrandr
, libXScrnSaver
, alsaLib
, dbus
, at-spi2-atk
, cups
, glibc
}:

let
  dependencies = [
    stdenv.cc.cc
    stdenv.cc.libc
    glib
    nss
    nspr
    gtk3
    pango
    atk
    cairo
    gdk_pixbuf
    libX11
    libxcb
    libXcomposite
    libXcursor
    libXdamage
    libXext
    libXfixes
    libXi
    libXrender
    libXtst
    expat
    libuuid
    libXrandr
    libXScrnSaver
    alsaLib
    dbus
    at-spi2-atk
    cups
    glibc
  ];

  libPath = lib.makeLibraryPath dependencies;
  searchPath = lib.makeSearchPathOutput "lib" "lib64" dependencies;

in stdenv.mkDerivation rec {
  name = "trilium-${version}";
  version = "0.24.5";

  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];

  src = fetchurl {
    url = "https://github.com/zadam/trilium/releases/download/v${version}/trilium-linux-x64-${version}.7z";
    sha256 = "0dpkw875k941wkj14r3x86q15da3kjihb4lg4sjxbmhq2gv4jdjv";
  };

  unpackCmd = ''
    ${p7zip}/bin/7zr x $curSrc
  '';

  installPhase = ''
    mkdir -p $out/bin
    mkdir -p $out/lib/trilium

    cp -r ./* $out/lib/trilium
    ln -s $out/lib/trilium/trilium $out/bin/trilium
  '';

  postFixup = ''
    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
      --set-rpath "${libPath}:${searchPath}:$out/lib/trilium" \
      $out/lib/trilium/trilium
    find $out/lib/trilium -name "*.node" -exec patchelf --set-rpath "${libPath}:${searchPath}:$share" {} \;
  '';

  meta = with stdenv.lib; {
    description = "Trilium Notes is a hierarchical note taking application with focus on building large personal knowledge bases.";
    homepage = https://github.com/zadam/trilium;
    license = licenses.agpl3;
    platforms = platforms.linux;
    maintainers = with maintainers; [ rasendubi ];
  };
}
```
