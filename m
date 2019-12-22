From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat: init at 9
Date: Sun, 22 Dec 2019 17:53:21 +0000
Message-ID: <62314.c568287957@nixpkgs.nixlore.dev>
In-Reply-To: <62314@nixpkgs.nixlore.dev>
References: <62314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62314#issuecomment-568287957
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, I'm not so sure about the state of that `gnatboot` distfile on the gentoo servers.

If we need to use binaries, what about something like that as bootstrap?
That seems to be what gentoo does nowadays, too.

```nix
{ stdenv
, fetchurl
, autoPatchelfHook
, ncurses5 }:

stdenv.mkDerivation {
  pname = "gnats-bootstrap";
  version = "2014";

  buildInputs = [
    ncurses5
  ];

  nativeBuildInputs = [
    autoPatchelfHook
  ];

  src = fetchurl {
    name = "gnat-gpl-2014-x86_64-linux-bin.tar.gz";
    url = "https://community.download.adacore.com/v1/6eb6eef6bb897e4c743a519bfebe0b1d6fc409c6?filename=gnat-gpl-2014-x86_64-linux-bin.tar.gz";
    sha256 = "0cxpxbx3dnq6fsy4k3qil377znv8k13nn3xgfha9jmpm9p4shqw0";
  };

  buildPhase = ":";

  installPhase = ''
    mkdir -p $out
    cp -R . $out

    rm $out/bin/gps_exe
    rm -R $out/lib/python2.7/ $out/share/gdb-7.7/python-2.7.3 $out/lib/gtk-3.0 $out/lib/gps/gdk-pixbuf-2.0 $out/lib/gps $out/lib/libpyglib-gi-2.0-python.so.0.0.0
  '';
}
```

There are also binaries for a lot of architectures, more than on the gentoo mirrors.
