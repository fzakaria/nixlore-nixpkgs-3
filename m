From: "jamii" <jamii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unixODBC drivers for sqlite seem to be broken
Date: Wed, 20 Nov 2019 23:10:37 +0000
Message-ID: <73258.c556529939@nixpkgs.nixlore.dev>
In-Reply-To: <73258@nixpkgs.nixlore.dev>
References: <73258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73258#issuecomment-556529939
X-GitHub-Login: jamii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success:

```
with pkgs;

let

  # this driver only seems to build correctly when built against the mariadb-connect-c subrepo
  # (see https://github.com/NixOS/nixpkgs/issues/73258)
  subrepo = fetchFromGitHub {
    owner = "MariaDB";
    repo = "mariadb-connector-c";
    rev = "980f2dbea6586091333057bb2994b18747466942";
    sha256 = "1mw606kzz5yq5iicijqp12bq4wbsw34yc1sx8k223pa1yy7paf2z";
  };

in

stdenv.mkDerivation rec {
  pname = "unix-odbc-mariadb";
  version = "3.1.4";

  src = fetchFromGitHub {
    owner = "MariaDB";
    repo = "mariadb-connector-odbc";
    rev = "c921b500650eca535010f12e0d83417d2ef915ec";
    sha256 = "1mrby948kacy4mb0w5m1k1g6p61qlbqcjjccgvzpl6jbdbc0gmcf";
  };

  nativeBuildInputs = [ cmake ];
  buildInputs = [ unixODBC openssl libiconv ];

  preConfigure = ''
    # init the submodule
    mkdir libmariadb
    cp -aR ${subrepo}/* libmariadb
    chmod -R u+w libmariadb

    # we don't want to build a .pkg
    sed -i 's/ADD_SUBDIRECTORY(osxinstall)//g' CMakeLists.txt
  '';

  cmakeFlags = [
    "-DWITH_OPENSSL=ON"
    # on darwin this defaults to ON but we want to build against unixODBC
    "-DWITH_IODBC=OFF"
  ];

  passthru = {
    fancyName = "MariaDB";
    driver = if stdenv.isDarwin then "lib/libmaodbc.dylib" else "lib/libmaodbc.so";
  };
}
```

This works on mac too.

Should there be tests or something in the tree?
