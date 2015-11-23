From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do functors work?
Date: Mon, 23 Nov 2015 20:12:31 +0000
Message-ID: <11233.c159050070@nixpkgs.nixlore.dev>
In-Reply-To: <11233@nixpkgs.nixlore.dev>
References: <11233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11233#issuecomment-159050070
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what you mean. So this is more like a feature request.

Make this statement from nix-build:

"When evaluating Nix expressions, the expression evaluator will automatically try to call functions that it encounters."

be:

"When evaluating Nix expressions, the expression evaluator will automatically try to call **callables** that it encounters."

So that I don't need that extra `{}`.

**Use case**: higher-level `.overrideDerivation`, one step before...

Let `mkDerivation' = args: args // { __functor = mkDerivation; }`.
Now `overrideDerivation (mkDerivation args) (args: { foo = "bar"; })` would be (almost) equivalent to `(mkDerivation' args) // { foo = "bar"; }` to nix-build. If I have to add an extra fake argument, I lose the property of bubbling a derivation up to nix-build.

**Current use case for me**. I have a `buildImage = args: somedrv;`.

Without functor, to make it overridable I'd need:

```
buildImage = args: (somedrv // { overrideImage = newargs: buildImage (args // newargs); });
image1 = buildImage {...};
image2 = image1.overrideImage { overrides... };
```

With functor it _could_ be (but it's not because nix-build does not auto call the functor):

```
buildImage = args: args // { __functor = self: _: somedrv; };
image1 = buildImage {...};
image2 = image1 // { overrides... };
```

Simply put, nix-build currently auto calls functions. Just make it auto call functors too :) Would that be hard?
