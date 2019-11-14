From: "jamii" <jamii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unixODBC drivers for sqlite seem to be broken
Date: Thu, 14 Nov 2019 15:48:13 +0000
Message-ID: <73258.c553947559@nixpkgs.nixlore.dev>
In-Reply-To: <73258@nixpkgs.nixlore.dev>
References: <73258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73258#issuecomment-553947559
X-GitHub-Login: jamii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does indeed work if I patch the pre-built driver:

```
stdenv.mkDerivation rec {
  name = "unix-odbc-mariadb";
  src = fetchTarball {
    url = https://downloads.mariadb.com/Connectors/odbc/connector-odbc-3.1.5/mariadb-connector-odbc-3.1.5-ga-debian-x86_64.tar.gz;
    sha256 = "1yv4dh602byblnh102mrszl5z8kkc811j0p9d8p3m8rxihvfb8k5";
  };
  buildInputs = [
    unixODBC
    openssl_1_0_2
  ];
  dontConfigure = true;
  dontBuild = true;
  installPhase = ''
    mkdir -p $out/lib 
    cp libmaodbc.so $out/lib/libmaodbc.so
  '';
  preFixup = let
    rpath = lib.makeLibraryPath buildInputs;
  in ''
    patchelf --set-rpath ${rpath} $out/lib/libmaodbc.so
  '';
}
```
