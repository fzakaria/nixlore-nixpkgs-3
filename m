From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Replace `assert` with `meta.broken`
Date: Sat, 03 Mar 2018 22:12:14 +0000
Message-ID: <36229.c370184003@nixpkgs.nixlore.dev>
In-Reply-To: <36229@nixpkgs.nixlore.dev>
References: <36229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370184003
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh well. The real problem is: you say «worse», what you mean is it allows strictly less, I agree that the solution in Nixpkgs will be worse, but there is the position that it will do less and will be in some sense more lightweight and so it will be in some sense «better».

I have already implemented and committed multiple solutions to remove duplication between `buildInputs` and the function parameters, and all of them were explicitly criticised (not silently ignored) even when I was only committing them into packages that nobody but me updated. So I assume that some things will never happen — not because of stalling or problems with decision-making, but because of explicit opposition of many people. Powerful usable overrides are considered harmful, oh well. I don't want so many overrides to justify not using Hydra binaries for the rest of the system.

Also, I tried to keep a couple of latest versions by default for libraries, and that also was explicitly rejected. I think there is some idea about too many combinations making things untestable or the exact use pattern of library versions hard to establish or risk of having different default dependency versions for downstream packages and problems when combining them further downstream. 

The thing that happens with 3–5 years and limited implementation is not based as much on NIH, as on accumulation of support for some feature that makes reverting a small enough implementation unattractive.

The detail with `packageOverrides` is that the complicated `packageOverrides` expression is really a one-time cost, not per-package.

Ignoring all these flags etc. and just passing `null` leads to shorter default-case expressions anyway (and that is what too many people care about). As for `null`s not allowing to check something — why exactly? I can check for `null` just fine.

Copy-pastey expressions are not enough. when they are enough, if I fully buy all the idea that a separate version should not be specified, come at 16 non-blank lines with 10 lines to actually fill. Platforms from deps is iffy, unifying deps and arguments meets pushback, and the rest actually requires human input. So when you find out that people want the most limited packages possible, there is just nothing to generate.

It is probably better to make as much of the distinctions inside Nixpkgs as possible library functions, and not these splits into the lists like `nativeBuildInputs`. The most expensive part of Nixpkgs is the leaf package expressions, and if one could just give them a different `stdenv.mkDerivation`, the package version/patch database could be maintained together by everyone and the stdenvs could be different.

In the context of `meta.broken`, that probably means putting everything into `meta.broken`; maybe with optional-trace-generating wrappers around groups of conditions to hint whether the failure is likely to be a buildtime or a runtime one.
