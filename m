From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build SciPy with lapack-reference
Date: Sun, 03 May 2020 18:04:27 +0000
Message-ID: <86613.c623154036@nixpkgs.nixlore.dev>
In-Reply-To: <86613@nixpkgs.nixlore.dev>
References: <86613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86613#issuecomment-623154036
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openblas` is the default on 64-bit, openblasCompat on 32:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/alternatives/lapack/default.nix#L4

This is what Hydra is currently testing for scipy.  From my end I'm just using either openblas or mkl, but if you're willing to support the netlib blas I'd be happy to review/test a PR.  What's the draw over just using openblas?
