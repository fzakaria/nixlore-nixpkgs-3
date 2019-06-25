From: "gyren" <gyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice needs update
Date: Tue, 25 Jun 2019 14:14:44 +0000
Message-ID: <63736.c505464299@nixpkgs.nixlore.dev>
In-Reply-To: <63736@nixpkgs.nixlore.dev>
References: <63736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63736#issuecomment-505464299
X-GitHub-Login: gyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for replying. I'm a newbie at nix, afraid not able to solve this.

when I was trying to update it, I got an error:

"error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory"

my overlay:
```nix
{stdenv, fetchurl
, libX11, glib, xorg, fontconfig, freetype
, zlib, libpng12, libICE, libXrender, cups, dpkg, }:

let
  arch = if stdenv.hostPlatform.system == "x86_64-linux" then "amd64"
         else "i386";

  version = "11.1.0.8392";
in stdenv.mkDerivation rec{
  name = "wpsoffice-${version}";

  src = fetchurl {
    url = "https://wdl1.cache.wps.cn/wps/download/ep/Linux2019/8392/wps-office_${version}_${arch}.deb";
    sha256 = "0bvwnx85ph4m236s85iwqid5dvym21qcikr32r7c9kqr714njxgg";
  };

  sourceRoot = ".";

  unpackCmd = ''
    dpkg-deb -x "$src" .
  '';

  buildPhase = ":";   # nothing to build

  buildInputs = [ dpkg ];

  installPhase = ''
    mkdir $out

    cp -r usr/bin usr/share opt $out/

    for i in wps wpp et; do
      substituteInPlace $out/bin/$i \
        --replace /opt/kingsoft/wps-office $out/opt/kingsoft/wps-office
      chmod +x $out/bin/$i

      substituteInPlace $out/share/applications/wps-office-$i.desktop \
        --replace /usr/bin $out/bin
    done
  '';

  preFixup = let
    libPath = stdenv.lib.makeLibraryPath [
      libX11
      libpng12
      glib
      xorg.libSM
      xorg.libXext
      fontconfig
      zlib
      freetype
      libICE
      cups
      libXrender
      stdenv.cc.cc.lib
    ];
  in ''
    for i in wps wpp et; do
    patchelf \
      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
      --set-rpath "$out/opt/kingsoft/wps-office/office6:${libPath}" \
      $out/opt/kingsoft/wps-office/office6/$i
    done
  '';

  meta = {
    description = "Office program originally named Kingsoft Office";
    homepage = http://wps-community.org/;
    platforms = [ "i686-linux" "x86_64-linux" ];
    hydraPlatforms = [];
  };
}
```
