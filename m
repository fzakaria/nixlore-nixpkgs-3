From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Downgrade glibc in FHS user environment
Date: Sun, 02 Jul 2017 21:33:18 +0000
Message-ID: <26167.c312518326@nixpkgs.nixlore.dev>
In-Reply-To: <26167@nixpkgs.nixlore.dev>
References: <26167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26167#issuecomment-312518326
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now this is becoming problematic. After a channel update I'm getting:
```
/usr/lib/libc.so.6: version `GLIBC_2.25' not found (required by /nix/store/hfxg6wnh0vm1vybn6973yfskwf55ih2m-expat-2.2.1/lib/libexpat.so.1)
```
It means I must be doing something wrong as I thought nothing depending on the newer libc could have been pulled in. This is (part) of the expression I'm using.
```nix
{ pkgs ? import <nixpkgs> {} }:

let
  pkgsOld = import (pkgs.fetchFromGitHub {
    owner  = "NixOS";
    repo   = "nixpkgs-channels";
    rev    = "55cc7700e968001c9ac79190fbcf25ed3620680a";
    sha256 = "0mpg08hzgzp0ncr3z741w9sb9chi0xc70pshyv34zazgjk13nn4k";
  }) {};

  deps = pkgs:
  with pkgs;
  with pkgs.xorg; [
    alsaLib udev freetype fontconfig
    glib cairo pango gtk2 gdk_pixbuf
    zlib xdg_utils SDL2 mesa_glu openal
    libSM libpng12 libogg curl
    libnghttp2 libssh2 openssl 
    libX11 libXxf86vm libXcursor
    libXft libXrandr libXext 
    libXi libXinerama
  ];

  fhs = {
    name = "sandbox";
    multiPkgs = deps; 
    runScript = ''
      #!${pkgs.stdenv.shell}
      exec "$1" "''${@:2}"
    '';
  };

in pkgsOld.buildFHSUserEnv fhs
```
