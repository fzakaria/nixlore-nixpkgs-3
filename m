From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Wed, 28 Nov 2018 01:52:15 +0000
Message-ID: <51080.c442288134@nixpkgs.nixlore.dev>
In-Reply-To: <51080@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#issuecomment-442288134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51080&attempt_id=a67ee8d1-5ee2-48f3-8dea-b298cdc95bff)

Attempted: python2.pkgs.astunparse, python3.pkgs.astunparse, python2.pkgs.nbval, python3.pkgs.nbval, python2.pkgs.multiset, python3.pkgs.multiset, python3.pkgs.matchpy, python2.pkgs.hopcroftkarp, python3.pkgs.hopcroftkarp, python3.pkgs.pytest-mypy, python2.pkgs.perf, python3.pkgs.perf

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.matchpy, python2.pkgs.uarray, python3.pkgs.uarray

Partial log (click to expand)
```
Requirement already satisfied: six>=1.10 in /nix/store/pf66lm51k7j4md2qrwfyq12mxsf6xw35-python2.7-six-1.11.0/lib/python2.7/site-packages (from matplotlib==2.2.3) (1.11.0)
Requirement already satisfied: pytz in /nix/store/z872k3d9rmmhrgvj3bp5nmfq3qnyv297-python2.7-pytz-2018.5/lib/python2.7/site-packages (from matplotlib==2.2.3) (2018.5)
Requirement already satisfied: setuptools in /nix/store/sk2qwcccyrr6icr4fz1gfgcjpdz91l90-python2.7-bootstrapped-pip-18.1/lib/python2.7/site-packages (from kiwisolver>=1.0.1->matplotlib==2.2.3) (40.4.3)
Installing collected packages: matplotlib
Could not install packages due to an EnvironmentError: [Errno 28] No space left on device

builder for '/nix/store/463q30an283xcr4mafk1fi3x2kd34s91-python2.7-matplotlib-2.2.3.drv' failed with exit code 1
note: build failure may have been caused by lack of free disk space
cannot build derivation '/nix/store/v46pi33lzibm41snckr028n1ivs89h3p-python2.7-nbval-0.9.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/36ff94djw38yhwqiin3khyfmqrssv8af-python3.7-nbval-0.9.1.drv', '/nix/store/v46pi33lzibm41snckr028n1ivs89h3p-python2.7-nbval-0.9.1.drv' failed
```
