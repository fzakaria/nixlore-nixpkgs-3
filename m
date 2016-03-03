From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib/debug: strict, traceSeq and traceValSeq
Date: Thu, 03 Mar 2016 00:31:23 +0000
Message-ID: <13631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13631
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled across a few things while trying to debug my nixexprs:
- The function `strict` seems superseded, since we now have `seq` and `deepSeq`. Deprecate?

``` nix
  # evaluate everything once so that errors will occur earlier
  # hacky: traverse attrs by adding a dummy
  # ignores functions (should this behavior change?) See strictf
  #
  # Note: This should be a primop! Something like seq of haskell would be nice to
  # have as well. It's used fore debugging only anyway
  strict = x :
```
- `trace` (and by extension `traceVal`) is very helpful but only prints stuff in WHNF. That’s what one wants (especially with circular data structures), but often it is nice to be able to see deeper. I experimented a bit and found these two functions to be helpful:

``` nix
{
  traceSeq = x: y: builtins.trace (deepSeq x x) y;
  traceValSeq = v: traceVal (deepSeq v v);
}
```

As extensions to `trace` and `traceVal`, respectively.
One might argue that the suffix should be `deepSeq`, but `trace` itself already performs a `seq` on its first argument, so I think it’s fine to “escalate” it one step with the `Seq`. Also these functions are only used in debugging and the shorter debugging functions are to type, the nicer it is for the programmer.

@edolstra @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13631
