From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Mon, 31 Oct 2016 16:04:54 +0000
Message-ID: <10851.c257336499@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-257336499
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teh, Thanks for the blog post. As you mention, I should document what are the reports of the static analysis.

Before documenting what these errors are, I will briefly explain how these are collected and why these are real issues.  In the description, you can find that the final evaluation looks like `h = patch (g (fix f)) (g h)`.  This is made such that we can compare the dependencies of packages listed in `g`, by comparing `(g (fix f))` with `(g h)`.  `(g (fix f))` would _recompile_ packages which have updated sources.  `(g (fix f))` would be post-compilation _patched_ by replacing input changes of `(fix f)` by `h`.

The static analysis works on the original function of the fix-point `g` (nixpkgs function).  To make this analysis, we create an `annotate` function which will give a _depth_ number to every derivation produced by the package set, unless it is already numbered.  The [static analysis](https://github.com/NixOS/nixpkgs/blob/security-updates/pkgs/test/security/static-analysis.nix#L26-L29) runs something similar to:

``` nix
let
  pkgs =
    annotate 0 (pkgsFun (
      annotate 1 (pkgsFun (
        annotate 2 pkgs))));

  annotate = …;
  displayAnalysis = …;
in
  displayAnalysis pkgs
```

The _depth_ number is equivalent to unrolling the loop of the fix-point made is `top-level/default.nix`.
The displayIssues function collect the numbered derivations, and reports errors and warnings.
- **alias** (error): An alias is a derivation which is numbered with a _non-zero depth_.  An alias is a security issue as the patching mechanism is based on the hypothesis that all packages got evaluated in the last step of the iteration of nixpkgs.  This means that aliases are taken verbatim from `(fix f)`.
- **unpatched** (error): An unpatched package means that the dependencies of are taken from _depth larger than 1_ above the depth of the package it-self.  What this error implies is that if one of the dependency got changed, then we would not notice this change, and we would not patch the post-compilation output of the package.  Aliases are often the source of unpatched packages, when they are used as input of other packages, but this might not be the only one.  
- **recompile** (warning): A recompile package means that one of its dependencies has a _zero depth_ difference with the package.  This implies that this is part of the same evaluation, and that the package will add extra work-load to Hydra.  This is a warning as a few recompilation might be acceptable under specific conditions, such as statically-compiled packages.  If the number of recompilation is high, then this would defeat the purpose of this work, as this adds extra packages in the way of shipping security updates faster.

To run the static analysis, you can use the following commands:

``` shell
$ nix-instantiate ./pkgs/test/security/static-analysis.nix --eval-only --show-trace 2>&1 | \
     tee analysis.log | less
```

A summary can be obtain with the shell script `./pkgs/test/security/static-analysis-stats.sh`, which accept either one log file or two, to provide a summary or a difference of the statistics.
