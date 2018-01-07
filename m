From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: vmpk: 0.5.1 -> 0.6.2
Date: Sun, 07 Jan 2018 13:34:39 +0000
Message-ID: <33491.c355823193@nixpkgs.nixlore.dev>
In-Reply-To: <33491@nixpkgs.nixlore.dev>
References: <33491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33491#issuecomment-355823193
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried the latest trunk: it flashes a window and then does nothing.

```
{ stdenv, fetchurl, cmake, pkgconfig, unzip
, qt5, libpthreadstubs, libXdmcp, drumstick, docbook_xsl, libjack2
}:

let
  version = "0.7.0rc";
in stdenv.mkDerivation rec {
  name = "vmpk-${version}";

  meta = with stdenv.lib; {
    description = "Virtual MIDI Piano Keyboard";
    homepage    = "http://vmpk.sourceforge.net/";
    license     = licenses.gpl3Plus;
    platforms   = platforms.linux;
  };

  src = fetchurl {
    # url = "mirror://sourceforge/vmpk/${version}/${name}.tar.bz2";
    url = "https://sourceforge.net/code-snapshots/svn/v/vm/vmpk/code/vmpk-code-476-trunk.zip";
    sha256 = "0b2jqfhir1hci5fbfanf34qjq78c4y36ba8p4zkfv18jic4wrn86";
  };

  nativeBuildInputs = [ cmake pkgconfig unzip ];

  buildInputs = [ qt5.qtbase qt5.qtsvg qt5.qttools qt5.qtx11extras libpthreadstubs libXdmcp drumstick docbook_xsl libjack2 ];

  CXXFLAGS = "-O3 -march=native -mtune=native -DNDEBUG";

  preConfigure = "cd desktop";
}
```
