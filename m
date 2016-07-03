From: "Gomez" <Gomez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package fhem (home automation server)
Date: Sun, 03 Jul 2016 16:11:27 +0000
Message-ID: <16675.c230161017@nixpkgs.nixlore.dev>
In-Reply-To: <16675@nixpkgs.nixlore.dev>
References: <16675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16675#issuecomment-230161017
X-GitHub-Login: Gomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @bjornfor 
Unfortunaly no change:
My default.nix:

```
{ stdenv, makeWrapper, pkgconfig, perl, perlPackages, fetchurl, DeviceSerialPort }:

stdenv.mkDerivation rec {
  name = "fhem-${version}";
  version = "5.7";

  src = fetchurl {
    url = http://fhem.de/fhem-5.7.tar.gz;
    sha256 = "179fd251edb0bc7dbd775d7d6597fcfe7df88c2f7b39c5bbecf17defaa6b9539";
  };

  buildInputs = [ makeWrapper pkgconfig perl perlPackages.JSON DeviceSerialPort ];


  patchPhase = ''
    substituteInPlace Makefile --replace /opt $out
    substituteInPlace fhem.cfg --replace /opt/log $out/log
  '';

  makeFlags = ''
        PREFIX=$(out)
        INSTALL=install
        DESTDIR=$(out)
        PERLLIB=$(out)/lib/perl5/site_perl
        PERL=${perl}/bin/perl
  '';


  postFixup = ''
    for file in "$out"/*.pm "$out"/*.pl; do
        wrapProgram "$file" \
          --set PERL5LIB "$out/lib/perl5/site_perl:${with perlPackages; stdenv.lib.makePerlPath [
                JSON DeviceSerialPort
                ]}"
    done
  '';

  meta = {
    description = "File Manager and User Shell for the GNU Project";
    homepage = http://www.midnight-commander.org;
    license = "GPLv2+";
    maintainers = [ stdenv.lib.maintainers.sander ];
  };
}
```
