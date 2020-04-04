From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update nixUnstable + nixFlakes, remove nix1
Date: Sat, 04 Apr 2020 20:56:02 +0000
Message-ID: <84214.c609087998@nixpkgs.nixlore.dev>
In-Reply-To: <84214@nixpkgs.nixlore.dev>
References: <84214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84214#issuecomment-609087998
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix run nixpkgs.nixpkgs-review -c nixpkgs-review pr 84214` results in the following:
```
[52 built (2 failed), 638 copied (3103.7 MiB), 473.9 MiB DL]
error: build of '/nix/store/cfzyv4f5hmyncazdv1mrl3grpr19i795-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/84214
13 package marked as broken and skipped:
cadaver linuxPackages_hardkernel_4_14.mba6x_bl linuxPackages_hardkernel_4_14.nvidia_x11 linuxPackages_hardkernel_4_14.nvidiabl muslCross nix-delegate nix-deploy nix-exec nix-linter python37Packages.pythonnet python38Packages.libselinux python38Packages.nixpkgs-pytools python38Packages.pythonnet

2 package failed to build:
hydra-unstable python38Packages.nixpkgs

42 package built:
bundix cabal2nix cachix common-updater-scripts crystal2nix dep2nix disnix disnixos fusionInventory go2nix hydra-flakes hydra-migration lispPackages.quicklisp-to-nix lispPackages.quicklisp-to-nix-system-info nix nix-binary-cache nix-bundle nix-du nix-index nix-pin nix-plugins nix-prefetch nix-prefetch-bzr nix-prefetch-cvs nix-prefetch-docker nix-prefetch-git nix-prefetch-hg nix-prefetch-scripts nix-prefetch-svn nix-review nix-serve nix-update-source nixFlakes nixUnstable nixos-generators nixui pantheon.nixpkgs-github-update python37Packages.nixpkgs python37Packages.pythonix python38Packages.pythonix vgo2nix vulnix
```
Maybe a spurious failure on my system? Maybe safe to ignore? I dunno. But I'll leave this here in case it's useful.

hydra-unstable
```
builder for '/nix/store/sk2jwac7rk9hgcz9405amiqva5ihh73k-hydra-2020-03-24.drv' failed with exit code 2; last 10 log lines:
  hydra-eval-jobs.cc:158:38: error: base operand of '->' has non-pointer type 'nix::Attr'
    158 |                         auto v = (*a)->value->listElems()[n];
        |                                      ^~
  make[3]: *** [Makefile:440: hydra_eval_jobs-hydra-eval-jobs.o] Error 1
  make[3]: Leaving directory '/build/source/src/hydra-eval-jobs'
  make[2]: *** [Makefile:360: all-recursive] Error 1
  make[2]: Leaving directory '/build/source/src'
  make[1]: *** [Makefile:414: all-recursive] Error 1
  make[1]: Leaving directory '/build/source'
  make: *** [Makefile:344: all] Error 2
```
python38Packages.nixpkgs
```
builder for '/nix/store/avlyyyf7837na96321cd6v5wymnzir9f-python3.8-nixpkgs-0.2.4.drv' failed with exit code 1; last 10 log lines:
      import nix
  ModuleNotFoundError: No module named 'nix'


  ----------------------------------------------------------------------
  Ran 1 test in 0.000s

  FAILED (errors=1)
  Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
```
