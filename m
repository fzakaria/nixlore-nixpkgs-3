From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.distributed: 1.25.2 -> 1.25.3
Date: Thu, 07 Feb 2019 20:04:50 +0000
Message-ID: <55212.c461576317@nixpkgs.nixlore.dev>
In-Reply-To: <55212@nixpkgs.nixlore.dev>
References: <55212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55212#issuecomment-461576317
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks with errors like this:
```
Traceback (most recent call last):
  File "/nix/store/wz4rlcw5dkgzmx1xihjkw10skbf0f3lh-python3.7-distributed-1.25.3/bin/.dask-mpi-wrapped", line 8, in <module>
    from distributed.cli.dask_mpi import go
  File "/nix/store/wz4rlcw5dkgzmx1xihjkw10skbf0f3lh-python3.7-distributed-1.25.3/lib/python3.7/site-packages/distributed/cli/dask_mpi.py", line 4, in <module>
    from mpi4py import MPI
ModuleNotFoundError: No module named 'mpi4py'
```
I'll push a fix.
