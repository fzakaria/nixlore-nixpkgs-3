From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prevent `mkIf`'s from being `//`'d, and co.
Date: Wed, 06 Nov 2019 23:16:32 +0000
Message-ID: <72949.c550544912@nixpkgs.nixlore.dev>
In-Reply-To: <72949@nixpkgs.nixlore.dev>
References: <72949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72949#issuecomment-550544912
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I considered different things, but none really work out:

### `builtins.addErrorContext`
I tried using `builtins.addErrorContext` such that potentially with `--show-trace` it could have more information, but it turns out that this doesn't work with functions, which is what I'd need here:

```
$ nix-instantiate --eval -E '(builtins.addErrorContext "context" (throw "error!"))' --show-trace
error: context
error!
$ nix-instantiate --eval -E '(builtins.addErrorContext "context" (x: throw "error!")) 0' --show-trace
error: while evaluating anonymous function at (string):1:38, called from (string):1:1:
error!
```

### Detecting `//`
I also considered somehow detecting `//` being applied to `mkIf`'s, but that would necessitate all `mkIf`'s having some different set of attribute names (because if `attrNames a == attrNames b` then `a // b == b`, making the `//` undetectable). But this kind of implies that `mkIf`'s would have to be impure, potentially using `builtins.unsafeGetAttrPos` to distinguish different ones, which *might* work but it would be very unreliable and could make things strict which `mkIf` tries to prevent in the first place.

### `__cantIntersectThis`
A questionable solution by changing Nix would be to add some `__cantIntersectThis` attribute you can use such that
```
nix-repl> { __cantIntersectThis = true; } // { ... }
error: Can't intersect those attribute sets
```
