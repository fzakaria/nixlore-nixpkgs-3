From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pg_cron didn't work on postgresql_10
Date: Tue, 16 Jul 2019 08:30:34 +0000
Message-ID: <64876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64876
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Issue description
```sh
2019-07-16 16:17:56.379 CST [11353] FATAL:  could not load library "/nix/store/fcwzc7h6hmplgpz0nkgw10ymbyk9vzzj-postgresql-10.7/lib/pg_cron.so": /nix/store/fcwzc7h6hmplgpz0nkgw10ymbyk9vzzj-postgresql-10.7/lib/pg_cron.so: undefined symbol: CatalogUpdateIndexes
2019-07-16 16:17:56.379 CST [11353] LOG:  database system is shut down
```
### Steps to reproduce
```nix
{ nixpkgs ? (import <nixpkgs> {})} :
with nixpkgs;
# { stdenv, fetchFromGitHub, pkgs, postgresql, ... }:
let
  mysql_fdw = stdenv.mkDerivation rec {
    name = "mysql_fdw-${version}";
    version = "2.4";

    buildInputs = [ postgresql_10  pkgs.mysql ];

    src = fetchFromGitHub {
      owner  = "EnterpriseDB";
      repo   = "mysql_fdw";
      rev = "6d436e01266a0e04d7b4c9a4a5558b7da1284684" ;
      sha256 = "1i4xcyd4cs0rpx79ll8x41pv28xqwaydfg34y162b3wybxfp96sk";
    };

    buildPhase = ''
      sed -i 's,^PG_CPPFLAGS +=.*,PG_CPPFLAGS += -D _MYSQL_LIBNAME=\\"${pkgs.mysql}/lib/libmysqlclient$(DLSUFFIX)\\",' Makefile
      make USE_PGXS=1
    '';

    installPhase = ''
      mkdir -p $out/{lib,share/extension}
      cp *.so      $out/lib
      cp *.sql     $out/share/extension
      cp *.control $out/share/extension
    '';
  } ;
  oracle_fdw = stdenv.mkDerivation rec {
    name = "oracle_fdw-${version}" ;
    version = "2.0.0" ;

    buildInputs = [  postgresql_10 pkgs.oracle-instantclient ];

    src = fetchFromGitHub {
      owner = "laurenz" ;
      repo = "oracle_fdw" ;
      rev = "9c00b4a222184419a2fc9d6b5fc26c5367162930" ;
      sha256 = "076dx35284lnsbmmpirxsqa93hr4w1lj3cgccz1i5d0xb1ylgyas" ;
    } ;

    buildPhase = ''
      export ORACLE_HOME=${pkgs.oracle-instantclient}
      export OCI_LIB_DIR=$ORACLE_HOME/lib
      export OCI_INC_DIR=$ORACLE_HOME/include
      make USE_PGXS=1
    '';
    installPhase = ''
      mkdir -p $out/{lib,share/extension}
      cp *.so      $out/lib
      cp *.sql     $out/share/extension
      cp *.control $out/share/extension
    '';
  } ;
  pg_cron = pkgs.pg_cron.override {postgresql = postgresql_10; } ;
  timescaledb = pkgs.timescaledb.override {postgresql = postgresql_10; } ;
in
  pkgs.buildEnv rec {
    name = "my-postgresql-10.7";
    paths = [ postgresql_10 postgresql_10.lib pg_cron timescaledb mysql_fdw oracle_fdw ] ;
    buildInputs = [ pkgs.makeWrapper ];
    postBuild =
      ''
        mkdir -p $out/bin
        rm $out/bin/{pg_config,postgres,pg_ctl}
        cp --target-directory=$out/bin ${postgresql_10}/bin/{postgres,pg_config,pg_ctl}
        wrapProgram $out/bin/postgres --set NIX_PGLIBDIR $out/lib
      '';
  }

```
```sh
nix-build  nix.conf/my-postgresql-10.7/default.nix
/nix/store/fcwzc7h6hmplgpz0nkgw10ymbyk9vzzj-postgresql-10.7/bin/initdb -E 'UTF-8' --no-locale -D /home/op/my-env/nix.var/data/my-postgresql-10.7/5432/dat
/nix/store/fcwzc7h6hmplgpz0nkgw10ymbyk9vzzj-postgresql-10.7/bin/pg_ctl -D /home/op/my-env/nix.var/data/my-postgresql-10.7/5432/data -l /home/op/my-env/nix.var/log/my-postgresql-10.7/5432/logfile start '-o -h 127.0.0.1 -p 5432 -k /home/op/my-env/nix.var/data/my-postgresql-10.7/5432/data'
```
```
cat ./nix.var/data/my-postgresql-10.7/5432/data/postgresql.conf
...
shared_preload_libraries = 'pg_cron'
cron.database_name = 'postgres'

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64876
