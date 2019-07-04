From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sqlalchemy: Add Postgres support
Date: Thu, 04 Jul 2019 08:45:53 +0000
Message-ID: <64284.c508397458@nixpkgs.nixlore.dev>
In-Reply-To: <64284@nixpkgs.nixlore.dev>
References: <64284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64284#issuecomment-508397458
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look! I tried that at first, but the following does not work:

```nix
{ pkgs }:
  pkgs.buildEnv {
    name = "env-with-alembic";
    paths = [
      pkgs.python36
      pkgs.python36Packages.alembic
      pkgs.python36Packages.psycopg2
    ];
  }
```
If I enter that environment with `nix run`, or if I run

    nix run -f channel:nixos-unstable pkgs.python36Packages.alembic pkgs.python36Packages.psycopg2

then I get
```
  File "/nix/store/c6hlkdfgax83053hfcq90h787ljkph7n-python3.6-SQLAlchemy-1.2.14/lib/python3.6/site-packages/sqlalchemy/dialects/postgresql/psycopg2.py", line 584, in dbapi
    import psycopg2
ModuleNotFoundError: No module named 'psycopg2'
```
when running Alembic, whereas with the change in this PR, I can run it just fine.

What would be the proper way to make the psycopg2 backend available then?
