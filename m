From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Wed, 27 Dec 2017 12:47:34 +0000
Message-ID: <33057.c354109245@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-354109245
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have been bitten by this issue many times in the past, mostly due to other platform packages.
>
> One question still, is there any use of having an eager check, or this only matters for packages which are in the dependency tree.  For example, one use-case of an eager validity check might be to completely refuse the addition of packages having a specific license in Nixpkgs code.

It still would completely refuse to evaluate them even after this patchset, but it will allow peeking at their attrs. I'm unsure why would you want to completely refuse any access to any part of the derivation. Unless, of course, you don't want to be able to even `fetchurl` the offending sources. In which case I would recommend moving `meta.license` into the `fetchurl` and patch `mkDerivation` to inherit `meta` from its `src` by default (will help with automatically generated `homepage`s for `fetchFromGitHub` too, btw).

>        outputsList = map outputToAttrListElement outputs;
> -  in commonAttrs // { outputUnspecified = true; };
> +    in commonAttrs // {
> +      outputUnspecified = true;
> +      drvPath = assert condition; drv.drvPath;
> +      outPath = assert condition; drv.outPath;
>
> follow-up: I think exposing the `condition` here might be helpful in the future

You mean, expose a separate `condition` check for the top-level derivation? Please elaborate.

> as a way to filter out bad packages from the input lists, such as preventing X libraries to be used.

I do want this feature too, but I'm yet unsure on what is the best way to proceed here. My first though was to use `meta.tags` or similar for this and to allow banning packages by blacklisting them. E.g. I would love to tag everything made by Poettering with a "sucks" tag and blacklist it.

But there's a more uniform way: allow arbitrary filtering functions, e.g. (won't work, but you get the idea)

```
  nixpkgs.config.filter = p: elem p.meta.license licenseWhitelist;
```

and move all the white-listing and black-listing out of `check-meta.nix` into the lib for people to make their own filters.

Anyway, this can be discussed after we merge this patchset, I really want my `relatedPackages` patchset in master ASAP.

> Note, In the case of `check-meta.nix`, this `assert condition;` statement is only used to enforce the strictness of the condition, as it will throw before the assertion can catch it. There is no proper `false` value returned, unless the `config.handleEvalIssue` function is set to return it.

Correct. It is by design. If `check-meta.nix` or `handleEvalIssue` throws with a descriptive message => that's good, if it simply fails => one would get an assertion error at the very least.

>  let
> -  attrs = mkDerivationArg; # TODO: probably get rid of passing this one
> +  attrs = derivationArg // { inherit meta; };
>
> Revert this line, or keep it for another patch.  Doing this will actually create a new attribute set based on `derivationArg` only to lookup the `meta` attribute, while doing this on the `mkDerivationArg` will not create any new attribute set.

Ah, I didn't think about that. Reverted for now.
