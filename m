From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R cannot find 'cstdlib' header on Darwin
Date: Mon, 05 Feb 2018 09:36:04 +0000
Message-ID: <34615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34615
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On Darwin, clang executed inside R cannot find a C++ header 'cstdlib'. This problem can be solved by installing `libcxx` and putting
```
LDFLAGS += -L${HOME}/.nix-profile/lib
CPPFLAGS += -I${HOME}/.nix-profile/include/c++/v1
```
in `~/.R/Makevars`. However, it would be better if R does find 'cstdlib' without this hack.

### Steps to reproduce

1. Install R with rstan, which uses 'StanHeaders' including cstdlib:
```nix
rWrapper.override { packages = [ rPackages.rstan ]; }                   
```
2. Compile a Stan model, for example, this `example.stan`:
```stan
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
```
Then, 'cstdlib' is missing:
```R
> library(rstan); stan_model("example.stan")
Loading required package: ggplot2
Loading required package: StanHeaders
rstan (Version 2.16.2, packaged: 2017-07-03 09:24:58 UTC, GitRev: 2e1f913d3ca3)
For execution on a local, multicore CPU with excess RAM we recommend calling
rstan_options(auto_write = TRUE)
options(mc.cores = parallel::detectCores())
In file included from file164ca24ec5966.cpp:8:
In file included from /nix/store/vmlv8fccwzykmrqahv8qm8qzy752a4zx-r-StanHeaders-2.16.0-1/library/StanHeaders/include/src/stan/model/model_header.hpp:4:
In file included from /nix/store/vmlv8fccwzykmrqahv8qm8qzy752a4zx-r-StanHeaders-2.16.0-1/library/StanHeaders/include/stan/math.hpp:4:
In file included from /nix/store/vmlv8fccwzykmrqahv8qm8qzy752a4zx-r-StanHeaders-2.16.0-1/library/StanHeaders/include/stan/math/rev/mat.hpp:4:
In file included from /nix/store/vmlv8fccwzykmrqahv8qm8qzy752a4zx-r-StanHeaders-2.16.0-1/library/StanHeaders/include/stan/math/rev/core.hpp:4:
In file included from /nix/store/vmlv8fccwzykmrqahv8qm8qzy752a4zx-r-StanHeaders-2.16.0-1/library/StanHeaders/include/stan/math/rev/core/autodiffstackstorage.hpp:4:
/nix/store/vmlv8fccwzykmrqahv8qm8qzy752a4zx-r-StanHeaders-2.16.0-1/library/StanHeaders/include/stan/math/memory/stack_alloc.hpp:8:10: fatal error: 'cstdlib' file not found
#include <cstdlib>
         ^~~~~~~~~
1 error generated.
```
## Technical details

- system: `"x86_64-darwin"`
- host os: `Darwin 17.5.0, macOS 10.13.4`
- multi-user?: `no`
- sandbox: `no`
- version: `nix-env (Nix) 1.12pre5849_74f75c85`
- channels(mnacamura): `"darwin, nixpkgs-18.03pre126020.931a0b8be80"`
- nixpkgs: `/Users/mnacamura/Repos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34615
