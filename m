From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add the selectorFunction type
Date: Tue, 07 Aug 2018 22:49:08 +0000
Message-ID: <44601.c411227482@nixpkgs.nixlore.dev>
In-Reply-To: <44601@nixpkgs.nixlore.dev>
References: <44601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44601#issuecomment-411227482
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij is right that this is a special case of (one sensible?) function instance for Monoid, that is “a function which takes some `a` and returns an `m` that is a Monoid and can be merged”:

```
default :: Monoid m => a -> m
default = const default
merge :: Monoid m => (a -> m) -> (a -> m) -> (a -> m)
merge f g x = merge (f x) (g x)
```

In our case `a -> m` is `Attrs a -> List a`, which specializes the above definition in two dimensions: 1) the input can only be an attribute set and 2) the output list can only contain the same elements as the input set.
We could think of a lot more generalizations of `a -> m`; by definition `a` can be of any typy and `m` can be any of type that exists in `types.nix`, because they all implement `merge` and `default` and are therefore Monoids by construction.

You can easily achieve that generality in your definition as well, by giving `selectorFunction` an argument type `t` that specifies the output type and then copying how e.g. `coercedTo` defines their `merge` function (combining the arguments with `t.merge` instead of `concatMap`).

Update: lol, @nbp closes this PR as being too confusing for potential users while I’m proposing to make it more general first.
