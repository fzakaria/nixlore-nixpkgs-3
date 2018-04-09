From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: vmpk: 0.5.1 -> 0.6.2
Date: Mon, 09 Apr 2018 21:29:54 +0000
Message-ID: <33491.c379900075@nixpkgs.nixlore.dev>
In-Reply-To: <33491@nixpkgs.nixlore.dev>
References: <33491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33491#issuecomment-379900075
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pedrolcl Thanks for the info.
Here's the updated expression:
```
{ stdenv, fetchurl, cmake, pkgconfig
, qt5, libpthreadstubs, drumstick, libXdmcp
, docbook_xsl, libpulseaudio
}:

let
  version = "0.7.0";
in stdenv.mkDerivation rec {
  name = "vmpk-${version}";

  meta = with stdenv.lib; {
    description = "Virtual MIDI Piano Keyboard";
    homepage    = "http://vmpk.sourceforge.net/";
    license     = licenses.gpl3Plus;
    platforms   = platforms.linux;
  };

  src = fetchurl {
    url = "mirror://sourceforge/vmpk/${version}/${name}.tar.bz2";
    sha256 = "1sk78f32myzyxjfzp0kn15n7j7ihww3dix4akq2k6fcqzw9911l7";
  };

  nativeBuildInputs = [ cmake pkgconfig ];

  buildInputs = [ qt5.qtbase qt5.qtsvg qt5.qttools qt5.qtx11extras libpulseaudio libpthreadstubs drumstick libXdmcp docbook_xsl ];
}
```
Same result though.
