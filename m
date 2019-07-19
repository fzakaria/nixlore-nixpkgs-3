From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Fri, 19 Jul 2019 22:19:41 +0000
Message-ID: <64962.rc305541533@nixpkgs.nixlore.dev>
In-Reply-To: <64962.rc305224672@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev> <64962.rc305224672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#discussion_r305541533
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
> @@ -6,32 +6,22 @@
> [...]
> -  ];
> -
>    checkInputs = [
>      pytest
>      mock
> -#     Disable pytest_xdist tests for now, because our version seems to be too new.
> -#     pytest_xdist
> +    pytest_xdist

I tried not adding this, and the `checkPhase` fails with the following message:

```
ERROR: usage: py.test [options] [file_or_dir] [file_or_dir] [...]
py.test: error: unrecognized arguments: --max-worker-restart=5
  inifile: /build/SQLAlchemy-1.3.5/setup.cfg
  rootdir: /build/SQLAlchemy-1.3.5

builder for '/nix/store/4zac899pfwph14f01ycsylf9n1rgwg2g-python3.7-SQLAlchemy-1.3.5.drv' failed with exit code 4
error: build of '/nix/store/4zac899pfwph14f01ycsylf9n1rgwg2g-python3.7-SQLAlchemy-1.3.5.drv' on 'ssh://builder@13.56.251.157' failed: builder for '/nix/store/4zac899pfwph14f01ycsylf9n1rgwg2g-python3.7-SQLAlchemy-1.3.5.drv' failed with exit code 4
builder for '/nix/store/4zac899pfwph14f01ycsylf9n1rgwg2g-python3.7-SQLAlchemy-1.3.5.drv' failed with exit code 1
error: build of '/nix/store/4zac899pfwph14f01ycsylf9n1rgwg2g-python3.7-SQLAlchemy-1.3.5.drv', '/nix/store/rxarls8spq805ra976bf23glwwv804q8-python3.7-snowflake-sqlalchemy-1.1.13.drv' failed
```
