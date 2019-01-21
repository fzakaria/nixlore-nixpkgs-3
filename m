From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: cleanup postgis
Date: Mon, 21 Jan 2019 13:59:23 +0000
Message-ID: <54396.c456083247@nixpkgs.nixlore.dev>
In-Reply-To: <54396@nixpkgs.nixlore.dev>
References: <54396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54396#issuecomment-456083247
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it and it works just as master does (but using postgresql 11). The incantation is a bit ugly (mostly based on stolen code):

```
let
  pkgs = import (fetchTarball "https://github.com/danbst/nixpkgs/archive/afb270f60a8b9721741538d8fb563a73302cd39d.tar.gz") {};
  stdenv = pkgs.stdenv;
  pg = (pg:
      pkgs.buildEnv {
        name = "postgresql-and-plugins-${(builtins.parseDrvName pg.name).version}";
        paths = [ pg pg.lib (pkgs.postgresqlPackages.postgis.override { postgresql = pg; }) ];
        buildInputs = [ pkgs.makeWrapper ];
        postBuild = ''
          mkdir -p $out/bin
          rm $out/bin/{pg_config,postgres,pg_ctl}
          cp --target-directory=$out/bin ${pg}/bin/{postgres,pg_config,pg_ctl}
          wrapProgram $out/bin/postgres --set NIX_PGLIBDIR $out/lib
        '';
      }
    );
in stdenv.mkDerivation rec {
    name = "postgistest";
    buildInputs = with pkgs; [ (pg postgresql_11) ];
    shellHook =
  ''
    export PGDATA=`pwd`/data
    initdb --no-locale --encoding=UTF-8
    pg_ctl -D $PGDATA -l "$PGDATA/server.log" start
    sleep 2
    createdb postgistest
    psql postgistest -c "CREATE EXTENSION postgis;"
    psql postgistest -c "CREATE EXTENSION postgis_topology;"
    psql postgistest -c "SELECT ST_GeomFromText('POINT(1 1)');"
  '';
}
```
