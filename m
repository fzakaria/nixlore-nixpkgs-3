From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Sat, 04 Apr 2020 07:04:46 +0000
Message-ID: <83888.c608986866@nixpkgs.nixlore.dev>
In-Reply-To: <83888@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#issuecomment-608986866
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, they need to use the generic name if you are using the generic "blas" or "lapack". But, you can still directly depend on openblas or mkl if you want and use the directly.

This confuses me. So, we use the default `blas` and `lapack` everywhere, but then in one package I choose an different `blas`, so I pass in e.g. `blas = mkl;`. Then the `-lblas` that is introduced here won't function and `-lmkl` (don't know if that's the right name) would have to be added. Is that correct?

And to work-around that issue, one needs to wrap it first and pass in the wrapped blas.
```nix
let
  my_blas = blas.override {blasProvider = mkl;};
in numpy.override {blas = my_blas;}
```
It's a trivial operation but makes me think we should maybe have a `mkl-unwrapped` and `mkl` and same for others blas and lapack implementations so we can just do
