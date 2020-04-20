From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Mon, 20 Apr 2020 20:54:55 +0000
Message-ID: <83888.c616803809@nixpkgs.nixlore.dev>
In-Reply-To: <83888@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#issuecomment-616803809
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened https://github.com/NixOS/nixpkgs/pull/85636 to address documentation and fix the scipy issue. It looks like we were to quick to merge this, and it may make sense to revert for the time being. To be clear - I'm pretty sure I can address all of these issues - just may take a day or two to get back on track.

> When I build numpy with this, it does depend on mkl, but it fails to propagate properly in site.cfg, resulting in broken packages:

Ugh... this was my bad. It was a result of switching from runCommand to stdenv.mkDerivation - RPATH was getting shrunk. Fixed in 3c9c894f836.

> From looking at the sources it is not clear to me how this works: how do I tell in the inputs that I want a blas with the LP64 or the ILP64 interface?
> With the top level attributes openblasCompat and openblas this was pretty clear.

So the issue is that you can't use both LP64 and ILP64 interfaces in the same executable. So specifying `blas-ilp64` or something like that is not good because it means that you can also depend on `blas-lp64`. What's needed in the documentation is how to restrict your package to only working on one BLAS/LAPACK LP64. This is done currently in assert statements like:

```
assert (!blas.isILP64) && (!lapack.isILP64);
```

(`assert (!blas.is64bit) && (!lapack.is64bit);` originally)
