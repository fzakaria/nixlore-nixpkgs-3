From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gringo fails to build in master
Date: Tue, 01 Nov 2016 14:09:00 +0000
Message-ID: <19950.c257575382@nixpkgs.nixlore.dev>
In-Reply-To: <19950@nixpkgs.nixlore.dev>
References: <19950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19950#issuecomment-257575382
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This derivation, as suggested by @FRidh, works, but I can't work out why this is any different from the usual scons which really bothers me. It doesn't seem like a good fix for the problem.

``` nix
{ stdenv, fetchurl,
  bison, re2c,
  python2, makeWrapper
}:

let
  scons = stdenv.mkDerivation rec {
    version = "2.5.0";
    name = "scons-${version}";

    src = fetchurl {
      url = "mirror://sourceforge/scons/${name}.tar.gz";
      sha256 = "1sdcj8iapfzmlq7098yas40qwl6khsiwydbxv33sw81wy93nnagb";
    };

    buildInputs = [python2 makeWrapper];

    preConfigure = ''
    for i in "script/"*; do
    substituteInPlace $i --replace "/usr/bin/env python" "${python2}/bin/python"
    done
    '';
    buildPhase = "python setup.py install --prefix=$out --install-data=$out/share --install-lib=$(toPythonPath $out) --symlink-scons -O1";
    installPhase = "for n in $out/bin/*-${version}; do wrapProgram $n --suffix PYTHONPATH ':' \"$(toPythonPath $out)\"; done";

    pythonPath = [];
  };

in

stdenv.mkDerivation rec {
  name = "gringo-${version}";
  version = "4.5.4";

  src = fetchurl {
    url = "mirror://sourceforge/project/potassco/gringo/${version}/gringo-${version}-source.tar.gz";
    sha256 = "16k4pkwyr2mh5w8j91vhxh9aff7f4y31npwf09w6f8q63fxvpy41";
  };

  buildInputs = [ bison re2c scons ];

  patches = [
    ./gringo-4.5.4-cmath.patch
  ];

  buildPhase = ''
    scons --build-dir=release
  '';

  installPhase = ''
    mkdir -p $out/bin
    cp build/release/gringo $out/bin/gringo
  '';

  meta = with stdenv.lib; {
    description = "Converts input programs with first-order variables to equivalent ground programs";
    homepage = http://potassco.sourceforge.net/;
    platforms = platforms.linux;
    maintainers = [ maintainers.hakuch ];
    license = licenses.gpl3Plus;
  };
}
```
