From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pyaxmlparser: 0.3.15 -> 0.3.21
Date: Wed, 23 Oct 2019 15:59:59 +0000
Message-ID: <71822.r306007763@nixpkgs.nixlore.dev>
In-Reply-To: <71822@nixpkgs.nixlore.dev>
References: <71822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71822#pullrequestreview-306007763
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (unrelated python38 failures)
```
[3 built (2 failed), 11 copied (5.8 MiB), 3.0 MiB DL]
error: build of '/nix/store/rgzrdlgc4bw3y8npn52w7yb7k58yzpyj-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71822
2 package failed to build:
python38Packages.gplaycli python38Packages.pyaxmlparser

2 package were build:
python37Packages.gplaycli python37Packages.pyaxmlparser
```
gplaycli should still be looked at though:
```
[nix-shell:/home/jon/.cache/nix-review/pr-71822]$ ./results/python37Packages.gplaycli/bin/gplaycli --help
Traceback (most recent call last):
  File "/nix/store/pbzr1yh0cxhm2rbiczkrx6h7jaj1sdb8-python3.7-gplaycli-3.25/bin/.gplaycli-wrapped", line 7, in <module>
    from gplaycli.gplaycli import main
  File "/nix/store/pbzr1yh0cxhm2rbiczkrx6h7jaj1sdb8-python3.7-gplaycli-3.25/lib/python3.7/site-packages/gplaycli/gplaycli.py", line 36, in <module>
    from pkg_resources import get_distribution, DistributionNotFound
ModuleNotFoundError: No module named 'pkg_resources'
```
but that's outside the scope of this PR, merging

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
