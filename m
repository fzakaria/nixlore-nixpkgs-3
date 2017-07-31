From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] masterpdfeditor: init at 4.2.70
Date: Mon, 31 Jul 2017 07:55:10 +0000
Message-ID: <27790.c318995462@nixpkgs.nixlore.dev>
In-Reply-To: <27790@nixpkgs.nixlore.dev>
References: <27790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27790#issuecomment-318995462
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh So I did build it with `nix-build`. But with a slightly different default.nix file. And this worked without the above error.
```
{ pkgs ? import <nixpkgs> {} }:
  with pkgs;
  let
    version = "4.2.70";
    url = {
      "i686-linux" = "http://get.code-industry.net/public/master-pdf-editor-${version}_i386.tar.gz";
      "x86_64-linux" = "http://get.code-industry.net/public/master-pdf-editor-${version}_qt5.amd64.tar.gz";
    }."${stdenv.system}";
    sha1 = {
      "i686-linux" = "bfd8af8d68f52619504c83ea23e4dbe962a386d8";
      "x86_64-linux" = "1c7ffc8858ef5034d6f29f4ee783bc8fb4478fb5";
    }."${stdenv.system}";
    libs = {
      "i686-linux" = [
        stdenv.cc.cc
        glibc
        sane-backends
        qt4
        xorg.libXext
        xorg.libX11
        xorg.libXdmcp
        xorg.libXau
        xorg.libxcb
      ];
      "x86_64-linux" = [
        stdenv.cc.cc
        glibc
        sane-backends
        qt5.qtbase
        qt5.qtsvg
        xorg.libXext
        xorg.libX11
        xorg.libXdmcp
        xorg.libXau
        xorg.libxcb
      ];
    }."${stdenv.system}";
  in
    stdenv.mkDerivation {
      name = "masterpdfeditor-${version}";
      src = fetchurl {
        url = url;
        sha1 = sha1;
      };
      libPath = stdenv.lib.makeLibraryPath libs;
      dontStrip = true;
      installPhase = ''
        mkdir -pv $out/bin
        cp -v masterpdfeditor4 $out/bin/masterpdfeditor4
        cp -v masterpdfeditor4.png $out/bin/masterpdfeditor4.png
        cp -v -r stamps $out/bin/stamps
        cp -v -r templates $out/bin/templates
        cp -v -r lang $out/bin/lang
        cp -v -r fonts $out/bin/fonts
        patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
                 --set-rpath $libPath \
                 $out/bin/masterpdfeditor4
      '';
      meta = {
        description = "Master PDF Editor";
        homepage = "https://code-industry.net/free-pdf-editor/";
        license = stdenv.lib.licenses.unfreeRedistributable;
        platforms = stdenv.lib.platforms.linux;
        maintainers = stdenv.lib.maintainers.cmcdragonkai;
      };
    }
```
