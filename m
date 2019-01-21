From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: cleanup postgis
Date: Mon, 21 Jan 2019 16:38:33 +0000
Message-ID: <54396.c456133938@nixpkgs.nixlore.dev>
In-Reply-To: <54396@nixpkgs.nixlore.dev>
References: <54396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54396#issuecomment-456133938
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ingenieroariel much thanks for your test! BTW, with this PR you can simplify expression down to:
```
    let
      pkgs = import (fetchTarball "https://github.com/danbst/nixpkgs/archive/afb270f60a8b9721741538d8fb563a73302cd39d.tar.gz") {};
      pg = pkgs.postgresql_11.withPackages (ps: [   # ps stands for "plugins" or "packages"
          ps.postgis
      ]);
    in pkgs.mkShell rec {
        name = "postgistest";
        buildInputs = [ pg ];
        shellHook = ''
            export PGDATA=$PWD/data
            pg_ctl -D $PGDATA initdb -w
            pg_ctl -D $PGDATA -l "$PGDATA/server.log" start -w
            createdb postgistest
            psql postgistest -c "CREATE EXTENSION postgis;"
            psql postgistest -c "CREATE EXTENSION postgis_topology;"
            psql postgistest -c "SELECT ST_GeomFromText('POINT(1 1)');"
        '';
    };
```
