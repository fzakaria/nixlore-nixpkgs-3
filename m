From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeOverridable forces its original attrset rendering assert+override unusable
Date: Sun, 10 Nov 2019 21:27:33 +0000
Message-ID: <53487.c552236018@nixpkgs.nixlore.dev>
In-Reply-To: <53487@nixpkgs.nixlore.dev>
References: <53487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53487#issuecomment-552236018
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin
In your analysis you seem to conclude that the regression has happened in 9e4202d273e05c4585466385bc383581ac74d142. I would argue this is not true. Consider this:
```
nix-repl> ((assert false; 239) // { override = 30; }).override
error: assertion failed at (string):1:3
```
This seems to prove that the `//` is not as lazy as one could think. I guess, it must, at very least, evaluate its first argument to ensure that it is an attrset to begin with.

I tried to tweak the implementation of `makeOverridable` to ignore the original failure. If the problem was just with the evaluation of `builtins.isAttrs ff`, then it would be easy to just wrap it with `builtins.tryEval` and optimistically assume that "if it doesn't evaluate, it's an attrset". But one also needs to wrap the `ff` in `(ff // { override = ...`, which I don't know how to do in a satisfactory way.

Another way would be to get rid of the asserts that are now polluting the nixpkgs. For example I was always puzzled by these:
https://github.com/NixOS/nixpkgs/blob/84c44d8cafd909105a78bfcf191a0f6c7858c54d/pkgs/misc/ghostscript/default.nix#L9
Is it really a concern that someone will accidentally evaluate this in a context where `cups = null` and that will cause a subtle failure?

The asserts stand in the way of naively evaluating nixpkgs and this complicates a lot of the introspection that can be done. Those few that actually implement some more sensible constraints can be implemented via `meta.broken` instead.
