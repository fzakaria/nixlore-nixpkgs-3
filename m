From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy-mkl: undefined symbol: omp_get_num_procs
Date: Tue, 23 Oct 2018 19:32:38 +0000
Message-ID: <48876.c432387957@nixpkgs.nixlore.dev>
In-Reply-To: <48876@nixpkgs.nixlore.dev>
References: <48876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48876#issuecomment-432387957
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that not solved by setting `openmp` in `LD_LIBRARY_PATH`?  I had considered doing that in `mkl` directly, but ditched that approach in order to make the fixed-output derivation simpler.  There's a comment about it:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/science/math/mkl/default.nix#L3-L13

I could move the binaries themselves to a private derivation in a `let` binding, and then make the actual `mkl` package itself depend on `openmp` with this setupHook if you guys think it'd be preferable.  Doing so would make all of `mkl`'s dependencies "just work", without each package having to futz about with `LD_LIBRARY_PATH`.
