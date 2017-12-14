From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Thu, 14 Dec 2017 01:24:52 +0000
Message-ID: <29396.c351579341@nixpkgs.nixlore.dev>
In-Reply-To: <29396@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#issuecomment-351579341
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `lispPackages.cl-fuse`. @Ericson2314 could you fix it? It exports `NIX_LDFLAGS` with `-L/nix/store/wr579906xik1qbnblm0wq1nissxh53sy-fuse-2.9.7/lib` and runs `gcc` (wrapper), but `gcc` invokes unwrapped `gcc` without these `NIX_LDFLAGS`. Here is this sequence of steps: https://gist.github.com/orivej/4c8fc1b12d8d630edf24b6ff5f88cd80 (`141-142-sbcl` runs `sbcl`, which runs `gcc` in the same way as `142-143-gcc`, which runs the unwrapped `gcc` just like `143-144-gcc `.) Here is how `NIX_LDFLAGS` are defined: https://github.com/NixOS/nixpkgs/blob/ea15e43693908291b48f3852c32721a085aa8f84/pkgs/development/lisp-modules/define-package.nix#L23
