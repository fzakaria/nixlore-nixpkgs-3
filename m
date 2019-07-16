From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostgreSQL extension packaging could be improved
Date: Tue, 16 Jul 2019 08:45:56 +0000
Message-ID: <38616.c511725242@nixpkgs.nixlore.dev>
In-Reply-To: <38616@nixpkgs.nixlore.dev>
References: <38616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38616#issuecomment-511725242
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

State of things

Now second problem is kinda solved, as we have `postgresql.pkgs`, `postgresql11.pkgs` and so on for postgresql plugins. We also have `postgresql.withPackages (ps: [...])` which builds a postgresql environment with specific plugins (function extracted from NixOS module).

So, the first problem can now be solved in 2 ways:
1. 
```
services.postgresql =
    let
      package = pkgs.postgresql11;
    in {
      enable = true;
      package = package;
      extraConfig = "shared_preload_libraries = 'timescaledb'";
      extraPlugins = with package.pkgs;
        [ postgis
          timescaledb
          cstore_fdw
          pg_hll
          pg_cron
          pg_topn
        ];
    };
```
2.
```
services.postgresql =
    let
      package = pkgs.postgresql11.withPackages (ps: with ps; [
          postgis
          timescaledb
          cstore_fdw
          pg_hll
          pg_cron
          pg_topn
      ]);
    in {
      enable = true;
      package = package;
      extraConfig = "shared_preload_libraries = 'timescaledb'";
    };
```
Not sure about mergeability of configs in last example...

Docs are missing though.
