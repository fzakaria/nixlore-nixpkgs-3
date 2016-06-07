From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresql cannot find plugins
Date: Tue, 07 Jun 2016 03:11:26 +0000
Message-ID: <16032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16032
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On latest unstable as of this posting (nixos-16.09pre84674.fbde3a7) postgresql seems to have $libdir set incorrectly, making it impossible to load plugins such as PostGIS.

``` sql
root=# CREATE EXTENSION postgis;
ERROR:  could not access file "$libdir/postgis-2.2": No such file or directory
```

``` sh
> pg_config --libdir
/nix/store/w619ay8m1h84ym3kpqhl7mwfar6py2vc-postgresql-9.4.6-lib/lib
```

Compare 16.03:

``` sh
> pg_config --libdir
/run/current-system/sw/lib
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16032
