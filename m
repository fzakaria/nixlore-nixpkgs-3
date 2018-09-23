From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: make: *** No targets specified and no makefile found. Stop.
Date: Sun, 23 Sep 2018 06:06:55 +0000
Message-ID: <47208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47208
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when i build the mysql_fdw, this following error occur:
    make: *** No targets specified and no makefile found.  Stop.
how should i resolve it?

more details:
```shell
[larluo@larluo-nixos:~/my-env]$ cat nix.conf/postgresql-and-plugins-10.4/default.nix
{ stdenv, fetchFromGitHub, pkgs, postgresql, ... }:
let mysql_fdw = stdenv.mkDerivation rec {
  name = "mysql_fdw-${version}";
  version = "2.4";

  buildInputs = [ postgresql pkgs.mysql ];

  src = fetchFromGitHub {
    owner  = "EnterpriseDB";
    repo   = "mysql_fdw";
    rev = "6d436e01266a0e04d7b4c9a4a5558b7da1284684" ;
    sha256 = "0wzhbkp4c8sp6wrk4ilz3skxp14scdnm3mw2xmxxrsifymzs2f5n";
  };

  buildPhase = "USE_PGXS=1 make";

  installPhase = ''
    mkdir -p $out/{lib,share/extension}
    cp *.so      $out/lib
    cp *.sql     $out/share/extension
    cp *.control $out/share/extension
  '';
} ;
in
  pkgs.buildEnv rec {
    name = "postgresql-and-plugins-10.4";
    paths = [ postgresql postgresql.lib pkgs.postgis pkgs.pgjwt pkgs.pgtap pkgs.pg_cron mysql_fdw ] ;
    buildInputs = [ pkgs.makeWrapper ];
    postBuild =
      ''
        mkdir -p $out/bin
        rm $out/bin/{pg_config,postgres,pg_ctl}
        cp --target-directory=$out/bin ${postgresql}/bin/{postgres,pg_config,pg_ctl}
        wrapProgram $out/bin/postgres --set NIX_PGLIBDIR $out/lib
      '';
  }

[larluo@larluo-nixos:~/my-env]$ nix-build -E 'with import <nixos-unstable> {}; callPackage ./nix.conf/postgresql-and-plugins-10.4/default.nix {}'
these derivations will be built:
  /nix/store/fbq6397f2i7fh4v6dq6wiayxpd838in6-mysql_fdw-2.4.drv
  /nix/store/d8slw2i8zvjhqd13fmbcwmvf3wj9m0hs-postgresql-and-plugins-10.4.drv
building '/nix/store/fbq6397f2i7fh4v6dq6wiayxpd838in6-mysql_fdw-2.4.drv'...
unpacking sources
unpacking source archive /nix/store/mfn9v7fzmh86000jac9128l1icdw8xcf-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
make: *** No targets specified and no makefile found.  Stop.
builder for '/nix/store/fbq6397f2i7fh4v6dq6wiayxpd838in6-mysql_fdw-2.4.drv' failed with exit code 2
cannot build derivation '/nix/store/d8slw2i8zvjhqd13fmbcwmvf3wj9m0hs-postgresql-and-plugins-10.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/d8slw2i8zvjhqd13fmbcwmvf3wj9m0hs-postgresql-and-plugins-10.4.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47208
