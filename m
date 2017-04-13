From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stencyl Nix package?
Date: Thu, 13 Apr 2017 08:12:26 +0000
Message-ID: <24487.c293822952@nixpkgs.nixlore.dev>
In-Reply-To: <24487@nixpkgs.nixlore.dev>
References: <24487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24487#issuecomment-293822952
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I've made some progress. I'm now using `patchelf` to reassign the interpreters for the bundled executables with one in the Nix store. Below is my updated `default.nix` file.

I am getting an error now though, in which a bundled executable, `$out/share/stencyl/plaf/haxe/haxelib`, fails to run due to a missing shared library, `$out/share/stencyl/plaf/neko-linux/libneko.so`. The shared library is bundled with Stencyl; I'm not sure how to fix this error. Any ideas @Mic92 ?
```nix
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

let
  version = "1.2.0";
in
  stdenv.mkDerivation {

  name = "stencyl-${version}";

  src = fetchurl {
    url = "http://www.stencyl.com/download/get/lin64/";
    name = "Stencyl-64-full.tar.gz";
    sha256 = "0adgsisk95hp0kiwzj49nb6w2d8g6hi0snkqbp1l7x5mhgf00zf2";
  };

  buildInputs = [
    file
    makeWrapper
  ];

  unpackCmd = ''
    tar -xf $curSrc --one-top-level=stencyl
  '';

  buildPhase = ''
    find -executable -type f -exec file {} \; | \
    grep 'ELF.*executable.*interpreter' | \
    awk '{print $1}' | \
    tr -d ':' | \
    while read elf_executable; do
      echo "Patching ELF interpreter for $elf_executable"
      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$elf_executable"  
    done
  '';

  installPhase = let
    dependencies = [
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
    libPath = stdenv.lib.makeLibraryPath dependencies;
    binPath = stdenv.lib.makeBinPath [ psmisc ];
  in ''
    mkdir -p $out/bin $out/share/stencyl
    mv * $out/share/stencyl
    makeWrapper "$out/share/stencyl/Stencyl" "$out/bin/stencyl" \
      --prefix LD_LIBRARY_PATH : "${libPath}:$out/share/stencyl/plaf" \
      --prefix PATH : "${binPath}"
  '';

}
```
