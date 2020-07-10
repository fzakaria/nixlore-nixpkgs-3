From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Zettlr
Date: Fri, 10 Jul 2020 17:23:56 +0000
Message-ID: <81516.c656791585@nixpkgs.nixlore.dev>
In-Reply-To: <81516@nixpkgs.nixlore.dev>
References: <81516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81516#issuecomment-656791585
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opening an existing directory works with this, though deleting files seems to be a problem (seems to only have an implementation for deleting to another directory (like gvfs, haven't tested) and no force removal).

nix
<pre>
    { stdenv, fetchurl
    , mesa, libdrm, atomEnv
    , dpkg, cpio, makeWrapper, wrapGAppsHook, autoPatchelfHook }:

    stdenv.mkDerivation rec {
      pname = "zettlr";
      version = "1.7.1";

      src = fetchurl {
        url = "https://github.com/Zettlr/Zettlr/releases/download/v${version}/Zettlr-${version}-amd64.deb";
        sha256 = "0wylkkx6p9p3hwf50xr0s1kjphld0a64m8gfm438lhg2ypla8q93";
      };

      nativeBuildInputs = [ dpkg makeWrapper wrapGAppsHook ];

      dontUnpack = true;
      dontConfigure = true;
      dontBuild = true;

      installPhase = ''
        runHook preInstall

        dpkg --fsys-tarfile $src | tar --extract

        mkdir -p $out
        cp -r usr/share $out
        cp -r opt/Zettlr $out/share

        mkdir -p $out/bin
        ln -s $out/share/Zettlr/zettlr $out/bin/zettlr

        runHook postInstall
      '';

      preFixup = ''
        patchelf \
          --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
          --set-rpath "$out/share/Zettlr:${atomEnv.libPath}:${stdenv.lib.makeLibraryPath [ mesa libdrm ]}" \
          $out/share/Zettlr/zettlr
      '';

      dontStrip = true;
      dontPatchELF = true;

      meta = with stdenv.lib; {
        description = "A markdown editor for writing academic texts and taking notes";
        homepage = "https://www.zettlr.com";
        platforms = [ "x86_64-linux" ];
        license = licenses.gpl3;
        maintainers = with maintainers; [ ];
      };
    }
</pre>
