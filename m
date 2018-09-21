From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune: 1.1.1 -> 1.2.1
Date: Fri, 21 Sep 2018 08:39:24 +0000
Message-ID: <47074.c423459297@nixpkgs.nixlore.dev>
In-Reply-To: <47074@nixpkgs.nixlore.dev>
References: <47074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47074#issuecomment-423459297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47074&attempt_id=e167d41b-25bf-4cec-b687-a29cadde029e)

Attempted: pyre

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/hack_parallel'
dune build @install -j auto --profile release
File "dune", line 2, characters 13-41:
2 | (copy_files# external/taint/test/*.ml{,i})
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Error: cannot find directory: external/taint/test
make: *** [Makefile:32: release] Error 1
builder for '/nix/store/82yag87ycyhbr97gb4mzny10d4mqxjnl-pyre-0.0.11.drv' failed with exit code 2
cannot build derivation '/nix/store/xh48y0cpp06dqw6b3vf6hsvqw73xr2dm-pyre-check-0.0.11.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xh48y0cpp06dqw6b3vf6hsvqw73xr2dm-pyre-check-0.0.11.drv' failed
```
