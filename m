From: "xurei" <xurei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postman - Relocation error
Date: Tue, 06 Feb 2018 18:04:33 +0000
Message-ID: <34675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34675
X-GitHub-Login: xurei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to create a package for Postman (https://www.getpostman.com/)

The build script works fine, execution fails : 
`
result/bin/postman: relocation error: /nix/store/g1g31ah55xdia1jdqabv1imf6mcw0nb1-glibc-2.25-49/lib/libresolv.so.2: symbol __res_maybe_init, version GLIBC_PRIVATE not defined in file libc.so.6 with link time reference
`


### Steps to reproduce
With that file : 
```
{ stdenv, lib, gnome2, fetchurl, pkgs, xlibs }:

stdenv.mkDerivation rec {
  name = "postman-${version}";
  version = "5.5.2";

  src = fetchurl {
    url = "https://dl.pstmn.io/download/version/${version}/linux64";
    sha1 = "68886197A8375E860AB880547838FEFC9E12FC64";
    name = "${name}.tar.gz";
  };

  buildPhase = ":";   # nothing to build

  installPhase = ''
    mkdir -p $out/usr/share/postman
    cp -R * $out/usr/share/postman
    mkdir -p $out/bin
    ln -s $out/usr/share/postman/Postman $out/bin/postman
  '';

  preFixup = let
    libPath = lib.makeLibraryPath [
      stdenv.cc.cc.lib
      gnome2.pango
      pkgs.atk
      pkgs.alsaLib
      pkgs.cairo
      pkgs.cups
      pkgs.expat
      pkgs.gdk_pixbuf
      pkgs.glib
      pkgs.freetype
      pkgs.fontconfig
      pkgs.nss
      pkgs.nspr
      xlibs.libX11
      xlibs.libxcb
      xlibs.libXi
      xlibs.libXcursor
      xlibs.libXdamage
      xlibs.libXrandr
      xlibs.libXcomposite
      xlibs.libXext
      xlibs.libXfixes
      xlibs.libXrender
      xlibs.libX11
      xlibs.libXtst
      xlibs.libXScrnSaver
    ];
  in ''
    patchelf \
      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
      --set-rpath "${libPath}:$out/usr/share/postman" \
      $out/usr/share/postman/Postman
    patchelf --set-rpath "${libPath}" $out/usr/share/postman/libnode.so
    patchelf --set-rpath "${libPath}" $out/usr/share/postman/libffmpeg.so
  '';

  meta = with stdenv.lib; {
    homepage = https://www.getpostman.com;
    description = "API Development Environment";
    license = licenses.mit;
    platforms = platforms.linux;
    maintainers = with maintainers; [ xurei ];
  };
}
```
In CLI : 
```
nix-build . -A postman
result/bin/postman
```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 17.09.2955.76614894f34 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2955.76614894f34"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34675
