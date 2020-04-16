From: "zakkor" <zakkor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New package WIP: upwork
Date: Thu, 16 Apr 2020 16:30:04 +0000
Message-ID: <30654.c614758601@nixpkgs.nixlore.dev>
In-Reply-To: <30654@nixpkgs.nixlore.dev>
References: <30654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30654#issuecomment-614758601
X-GitHub-Login: zakkor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They recently updated it, changing the directory structure completely, where the binary lives in /opt now.
Here's my version, it's just another wrapped electron app that I got somewhere from nixpkgs, adapted for Upwork:

```
{ stdenv, fetchurl, dpkg, wrapGAppsHook
, alsaLib, atk, at-spi2-atk, at-spi2-core, cairo, cups, dbus, expat, fontconfig, freetype
, gdk-pixbuf, glib, gtk3, libnotify, libX11, libXcomposite, libXcursor, libXdamage, libuuid
, libXext, libXfixes, libXi, libXrandr, libXrender, libXtst, nspr, nss, libxcb
, pango, systemd, libXScrnSaver, libcxx, libpulseaudio }:

stdenv.mkDerivation rec {
  name = "upwork-${version}";
  version = "5.3.3-883";

  src = fetchurl {
    url = https://updates-desktopapp.upwork.com/binaries/v5_3_3_883_1f817bc1fefd44e7/upwork_5.3.3.883_amd64.deb;
    sha256 = "072zns79w4h46bvbj23rvr8i12sf2l378ry0z3hchwcimkrph9wx";
  };

  nativeBuildInputs = [ 
    dpkg
    wrapGAppsHook
  ];

  dontWrapGApps = true;

  libPath = stdenv.lib.makeLibraryPath [
    libcxx systemd libpulseaudio
    stdenv.cc.cc alsaLib atk at-spi2-atk at-spi2-core cairo cups dbus expat fontconfig freetype
    gdk-pixbuf glib gtk3 libnotify libX11 libXcomposite libuuid
    libXcursor libXdamage libXext libXfixes libXi libXrandr libXrender
    libXtst nspr nss libxcb pango systemd libXScrnSaver
   ];

  unpackPhase = ''
    dpkg-deb -x ${src} ./
  '';

  installPhase = ''
    mv usr $out
    mv opt $out
    sed -e "s|/opt/|$out/opt/|g" -i $out/share/applications/upwork.desktop
    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
        $out/opt/Upwork/upwork

    wrapProgram $out/opt/Upwork/upwork \
        "''${gappsWrapperArgs[@]}" \
        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
        --prefix LD_LIBRARY_PATH : ${libPath}
  '';
}
```

I've never contributed to nixpkgs before, if anyone thinks this is useful I'd love to help add it to the main repo.
