From: "gpncarl" <gpncarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice needs update
Date: Mon, 28 Oct 2019 18:10:03 +0000
Message-ID: <63736.c547076735@nixpkgs.nixlore.dev>
In-Reply-To: <63736@nixpkgs.nixlore.dev>
References: <63736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63736#issuecomment-547076735
X-GitHub-Login: gpncarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have build it with my own file
so it can run now,but still have a lot of bugs to fix
but i have no idea how to fix it as a newbie
here is my default.nix
```nix
{ stdenv, lib, xlibs, fetchurl, autoPatchelfHook, dpkg, libX11, glib, xorg, fontconfig, freetype
, zlib, libpng12, libICE, libXrender, cups, libglvnd, nspr, sqlite
, nss, alsaLib, gnome2, atk, cairo, gdk_pixbuf }:
stdenv.mkDerivation rec {
  pname = "wps";
  version = "11.1.0.8865";

  src  = fetchurl {
    url = "https://wdl1.cache.wps.cn/wps/download/ep/Linux2019/8865/wps-office_${version}_amd64.deb";
    sha256 = "d25d3fb7c55ba9d71a022efbad8807450dbae55760bca922020d5526801cbd5f";
  };
  sourceRoot = ".";
  unpackCmd = ''
    dpkg-deb -x $src .
    '';

  nativeBuildInputs = [
    autoPatchelfHook # Automatically setup the loader, and do the magic
    dpkg
    libX11
    sqlite
    libpng12
    glib
    nspr
    libglvnd
    xorg.libSM
    xorg.libXext
    fontconfig
    zlib
    freetype
    libICE
    cups
    libXrender
    nss
    xlibs.libXcomposite
    xlibs.libXcursor
    xlibs.libXdamage
    xlibs.libXfixes
    xlibs.libXi
    xlibs.libXtst
    xlibs.libXrandr
    xlibs.libXScrnSaver
    alsaLib
    gnome2.pango
    cairo
    atk
    gnome2.gtk
    gdk_pixbuf
  ];

  installPhase = ''
    mkdir -p $out/bin
    cp -R usr/share $out/
    cp -R opt $out/
    cp -R etc $out/
    ln -s $out/opt/kingsoft/wps-office/office6/et $out/bin/et
    ln -s $out/opt/kingsoft/wps-office/office6/wpp $out/bin/wpp
    ln -s $out/opt/kingsoft/wps-office/office6/wps $out/bin/wps
    ln -s $out/opt/kingsoft/wps-office/office6/wpspdf $out/bin/wpspdf
    substituteInPlace \
      $out/share/applications/appurl.desktop \
      --replace /opt/ $out/opt/
    substituteInPlace \
      $out/share/applications/wps-office-et.desktop \
      --replace /usr/ $out/
    substituteInPlace \
      $out/share/applications/wps-office-pdf.desktop \
      --replace /usr/ $out/
    substituteInPlace \
      $out/share/applications/wps-office-wpp.desktop \
      --replace /usr/ $out/
    substituteInPlace \
      $out/share/applications/wps-office-wps.desktop \
      --replace /usr/ $out/
    '';

  meta = with lib; {
    homepage    = https://www.wps.cn/product/wpslinux;
    description = "WPS office";
    license = stdenv.lib.licenses.unfreeRedistributable;
    platforms   = platforms.linux;
  };
}

```
