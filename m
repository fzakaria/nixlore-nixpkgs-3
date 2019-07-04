From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.11.1 -> 2.11.2
Date: Thu, 04 Jul 2019 02:43:24 +0000
Message-ID: <64271.r257806597@nixpkgs.nixlore.dev>
In-Reply-To: <64271@nixpkgs.nixlore.dev>
References: <64271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64271#pullrequestreview-257806597
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ nix-review pr 64271` fails, breaks sage and sageWithDoc

 Fail log
```
builder for '/nix/store/g69h2ad1xxwmw10i0bigq9fiqgf1wzmw-sage-tests-8.8.drv' failed with exit code 1; last 10 log lines:
  sage -t --long /nix/store/4wwbhg1871gkbwljpjfrq615dgr6czkv-python-2.7.16-env/lib/python2.7/site-packages/sagenb/notebook/worksheet.py
      [579 tests, 5.94 s]
  sage -t --long /nix/store/nqxxyb9m2fnszly1y1rb1xfja0g9n4jy-sage-src-8.8/src/sage/tests/cmdline.py
      [238 tests, 38.66 s]
  ----------------------------------------------------------------------
  sage -t --long /nix/store/nqxxyb9m2fnszly1y1rb1xfja0g9n4jy-sage-src-8.8/src/sage/matrix/matrix_space.py  # 1 doctest failed
  ----------------------------------------------------------------------
  Total time for all tests: 3141.2 seconds
      cpu time: 7618.1 seconds
      cumulative wall time: 12044.8 seconds
cannot build derivation '/nix/store/9555s7rwkgm48pg72w9wv48l746kjh4b-sage-8.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sv7qicvcixqllj813bz87mwfyylmwnxx-sage-8.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/63k5jgvkgnpidxggp9s5h4fqxhdwd22j-env.drv': 2 dependencies couldn't be built
[107 built (1 failed), 578 copied (2422.3 MiB), 671.6 MiB DL]
error: build of '/nix/store/63k5jgvkgnpidxggp9s5h4fqxhdwd22j-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/64271
2 package failed to build:
sage sageWithDoc

14 package were build:
eclib giac giac-with-xcas gp2c lcalc pari python27Packages.cypari2 python27Packages.cysignals python27Packages.fpylll python27Packages.pplpy python37Packages.cypari2 python37Packages.cysignals python37Packages.fpylll python37Packages.pplpy
```
