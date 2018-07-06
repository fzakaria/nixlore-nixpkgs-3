From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.cvxopt: fix transient test failure
Date: Fri, 06 Jul 2018 17:56:15 +0000
Message-ID: <42918.c403105259@nixpkgs.nixlore.dev>
In-Reply-To: <42918@nixpkgs.nixlore.dev>
References: <42918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42918#issuecomment-403105259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42918&attempt_id=80b66055-3a1f-44d5-b0d9-418f92ca84e5)

Attempted: python3.pkgs.cvxopt

Partial log (click to expand)
```
clang-5.0: warning: argument unused during compilation: '--param ssp-buffer-size=4' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-idirafter /nix/store/q819d3vjz7vswpvkrfa9gck3ys8rmvcj-Libsystem-osx-10.11.6/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-idirafter /nix/store/lxqad4yxznyd27v5sdz5jrazvqyjlay4-gfortran-7.3.0/lib/gcc/x86_64-apple-darwin/7.3.0/include-fixed' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/cssxc3nfsvn3a88dsdjx0wr8wq61xv4v-libc++-5.0.2/include' [-Wunused-command-line-argument]
building of '/nix/store/8738r52can3dwx2crgbzxbd6i2whip9r-atlas-3.10.3.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/mjmsqf8v1bn0v4c4mdrwvimdpilnk6a6-liblapack-3.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9yk0gicww0ixxm6l0f4pfmjkqljlpg7w-openblas-liblapack-join.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r9qfj7kjmyx7kcwxdixcgk9r6yy2qxvx-python3.6-cvxopt-1.2.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/r9qfj7kjmyx7kcwxdixcgk9r6yy2qxvx-python3.6-cvxopt-1.2.0.drv' failed
```
