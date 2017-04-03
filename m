From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stencyl Nix package?
Date: Mon, 03 Apr 2017 18:27:25 +0000
Message-ID: <24487.c291230892@nixpkgs.nixlore.dev>
In-Reply-To: <24487@nixpkgs.nixlore.dev>
References: <24487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24487#issuecomment-291230892
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

I managed to get Stencyl running in my environment. I've included the `default.nix` file below; here are the steps I took to get it working:

- Downloaded and extracted the 64 bit Linux install file from http://www.stencyl.com/download/get/lin64/ in the same directory as `default.nix` inside a directory called `src`. Note the URL responds with a `tar.gz` download file. However, I had trouble getting `fetchurl` to work with this URL because it doesn't end with a `.tar.gz` -- is there any way to force recognition of the `tar.gz` bundle, so it unpacks it appropriately?
- I had to change the `src/Stencyl` bash executable to simply use `java` instead of the bundled run-time. This is because `makeWrapper` is used in the `installPhase`, making `java` available in the executable's path. Is there is nicer way to do this directly in `default.nix`?
- Install with `nix-env -f default.nix -i stencyl`. @Mic92, it installed fine without specifying a 32-bit install; I think Stencyl has added support for 64-bit dependencies since the docs were written on how to install it on Linux.

Any other ways I can improve this?
```nix
{ pkgs ? import <nixpkgs> {} }:

let
  version = "1.2.0";
in
  pkgs.stdenv.mkDerivation {

  name = "stencyl-${version}";

  src = ./src;

  buildInputs = with pkgs; [
    makeWrapper
  ];

  /*unpackCmd = ''*/
    /*tar -xf $curSrc --one-top-level=stencyl*/
  /*'';*/

  installPhase = let
    dependencies = with pkgs; [
      boehmgc
      xorg.libXext
      xorg.libXtst
      xorg.libXi
      xorg.libXt
      xorg.libXpm
      xorg.libXp
      xorg.libXmu
      xorg.libICE
      xorg.libSM
      xorg.libX11
      xorg.libXau
      xorg.libXcursor
      xorg.libXdmcp
      xorg.libXfixes
      xorg.libXinerama
      xorg.libXrandr
      xorg.libXrender
      ncurses
      gtk2-x11
      atk
      cairo
      expat
      fontconfig
      fontconfig-ultimate
      freetype
      glib
      gnome2.pango
      libpng
      zlib
      nss
      nspr
      curl
      alsaLib
      jdk
    ];
    libPath = pkgs.stdenv.lib.makeLibraryPath dependencies;
  in ''
    mkdir -p $out/bin $out/share/stencyl
    mv * $out/share/stencyl
    makeWrapper "$out/share/stencyl/Stencyl" "$out/bin/stencyl" \
      --prefix LD_LIBRARY_PATH : "${libPath}" --prefix PATH : "${libPath}"
  '';

}
```
