From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnss-sdr: init at 0.0.9 (and patch armadillo's buildInputs)
Date: Fri, 21 Jul 2017 09:07:02 +0000
Message-ID: <27505.c316948166@nixpkgs.nixlore.dev>
In-Reply-To: <27505@nixpkgs.nixlore.dev>
References: <27505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27505#issuecomment-316948166
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@juliendehos: The fix I'm proposing here in nixpkgs would mean that you could get rid of:
```
#define ARMA_USE_LAPACK
#define ARMA_DONT_USE_WRAPPER
```
and `-lopenblas`. If we add this fix the `ARMA_USE_LAPACK` would globally be encoded in the armadillo installation and linking with `-larmadillo` would transitively link the openBLAS routines.
