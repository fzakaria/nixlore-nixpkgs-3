From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep-make: 2.6.7 -> 2.6.8
Date: Fri, 15 Jul 2016 17:40:28 +0000
Message-ID: <16981.c233018127@nixpkgs.nixlore.dev>
In-Reply-To: <16981@nixpkgs.nixlore.dev>
References: <16981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16981#issuecomment-233018127
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Oh and you're doing a thorough job at it too... Oh well, at least I didn't waste too much time on it :D

For reference:
```
{ stdenv, fetchurl }:

let version = "2.6.8"; in
stdenv.mkDerivation rec {
  name = "gnustep-make-${version}";

  src = fetchurl {
    url = "http://ftpmain.gnustep.org/pub/gnustep/core/${name}.tar.gz";
    sha256 = "0r00439f7vrggdwv60n8p626gnyymhq968i5x9ad2i4v6g8x4gk0";
  };

  patchPhase = ''
    substituteInPlace GNUmakefile.in \
      --replace which type \
      --replace 'tooldir = $(DESTDIR)' 'tooldir = ' \
      --replace 'makedir = $(DESTDIR)' 'makedir = ' \
      --replace 'mandir  = $(DESTDIR)' 'mandir  = '
    substituteInPlace configure \
      --replace /Library/GNUstep "$out"
  '' + stdenv.lib.optionalString stdenv.isDarwin ''
    substituteInPlace FilesystemLayouts/apple \
      --replace /usr/local ""
  '' + stdenv.lib.optionalString (!stdenv.isDarwin) ''
    substituteInPlace FilesystemLayouts/fhs \
      --replace /usr/local "."
  '';

  installFlags = "DESTDIR=$(out)";

  configureFlags =
    if stdenv.isLinux then [ "--with-layout=fhs" ]
    else [ "--with-layout=apple" ];

  postInstall = ''
    mkdir -p $out/nix-support
  '' + stdenv.lib.optionalString stdenv.isDarwin ''
    cat >$out/nix-support/setup-hook <<EOF
      . $out/Library/GNUstep/Makefiles/GNUstep.sh
    EOF
  '' + stdenv.lib.optionalString (!stdenv.isDarwin) ''
    cat >$out/nix-support/setup-hook <<EOF
      . $out/share/GNUstep/Makefiles/GNUstep.sh
    EOF
  '';
}
```
