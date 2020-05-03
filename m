From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build SciPy with lapack-reference
Date: Sun, 03 May 2020 20:03:43 +0000
Message-ID: <86613.c623172409@nixpkgs.nixlore.dev>
In-Reply-To: <86613@nixpkgs.nixlore.dev>
References: <86613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86613#issuecomment-623172409
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `openblas` is the default on 64-bit, openblasCompat on 32:
> https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/alternatives/lapack/default.nix#L4
> 
> This is what Hydra is currently testing for scipy. From my end I'm just using either openblas or mkl, but if you're willing to support the netlib blas I'd be happy to review/test a PR. What's the draw over just using openblas?

I'm doing cross-tests between those implementations and their impact on the end-results.
I know very well that netlib is super slow, but my computations are not that heavy, I'm more interested into the correctness.

Strange @ openblas, I have to check again, I have a 64 bits system but openblasCompat is the only one working, when openblas is failing due to assert isLP64 something something.
