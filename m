From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R cannot find 'cstdlib' header on Darwin
Date: Wed, 07 Feb 2018 00:07:07 +0000
Message-ID: <34615.c363609536@nixpkgs.nixlore.dev>
In-Reply-To: <34615@nixpkgs.nixlore.dev>
References: <34615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34615#issuecomment-363609536
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test passed:
```nix
#! /usr/bin/env nix-shell --pure

with import <nixpkgs> {};

stdenv.mkDerivation {
  name = "r-darwin-libcxx-test";

  buildInputs = [ (rWrapper.override { packages = [rPackages.rstan]; }) ];

  shellHook = ''
    cat > example.stan << CODE
    data {
        int<lower=0> N;
        real X[N];
    }

    parameters {
        real Mu;
        real<lower=0> Sigma;
    }

    model {
        Mu ~ cauchy(0, 5);
        Sigma ~ cauchy(0, 5);
        X ~ normal(Mu, Sigma);
    }
    CODE
    Rscript -e 'library(rstan); stan_model("example.stan")'
    exit 0
  '';
}
```
Inside nix-shell, no problem. Outside nix-shell, clang called by R cannot find lbcxx headers.
I guess the point is that inside nix-shell, `NIX_LDFLAGS` and `NIX_CFLAGS_COMPILE` include paths to libcxx but outside nix-shell, these environmental variables are missing.
