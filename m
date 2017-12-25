From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Mon, 25 Dec 2017 21:58:44 +0000
Message-ID: <33057.c353892603@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-353892603
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to the name of the function, `drv` should be the first parameter.

I disagree. I didn't change the order of args of `addPassthru` because I didn't want to patch all the uses (I actually did that in the first version in nixos/related-packages-v3 branch, but then I got tired rebasing on every change of impl), but I think its `addPassthru` is wrong here. Reason: functions that modify data structures take structures as the last argument (because you commonly have to curry them), e.g. in Haskell:

```
$ ghci
λ> :m Data.Map
λ> :t Data.Map.insert
Data.Map.insert :: Ord k => k -> a -> Map k a -> Map k a
λ> :t Prelude.map
Prelude.map :: (a -> b) -> [a] -> [b]
```

I think, you argument here should be "you need to fix the order of arguments of `addPassthru`". I could do that later, if enough people care.
But I certainly don't want to introduce new functions with the wrong order of arguments.

> None of the `f`, `d`, `o` use the first of the two arguments this function passes to them, so it should not pass it at all. They also simply return their second argument (what else can be done with an output path?), so it should not be passed either.

Correct. In the current use-case all that generality is not needed, but I can imagine use cases when it would be needed (e.g. some outputs having more checks, like, say, accessing "debug" output would check `CC_FLAGS` has "-O0" or something).

In general, I modeled `extendDerivation` after `mapAttrs`-family of functions, which is why it takes `k: v:`-style arguments.

What is really needed here, I think, is the top level expression wrapped in `f null` for consistency. Fixed, updated the branch.

> The new function needs just one new argument `isValid` (or `{ isValid ? true; }`) to use as:
> ```
> drvPath = assert isValid; drv.${outputName}.drvPath;
> outPath = assert isValid; drv.${outputName}.outPath;
> ```

Correct. For this use case. But I'd rather add a function that covers all the use cases I can come up with, than introduce copy-paste later (`customization.nix` has copious amounts of copy-paste already, just look at the code there, like all the functions that modify outputs follow the same pattern, I would just generalize-rewrite half the functions there if I weren't sure it would cause the usual amounts of bikeshedding).
