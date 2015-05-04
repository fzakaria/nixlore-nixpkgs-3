From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documenting Nix attributes in source files
Date: Mon, 04 May 2015 13:25:47 +0000
Message-ID: <7692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7692
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: I am not working on this, this is a proposal.

I propose to integrate API-documentation in Nixexprs, as to be able to write any sensible programmer-facing documentation at all.

I have a few ideas from my beginner-perspective, though I am probably simplifying the issue.

As far as I see it we have attributes as basic semantic building blocks. Those are anything from nullary to n-ary, or 1-ary if we take currying into account. Since they follow a simple definition scheme, it should be not hard to find a recursive strategy on how to handle documenting them.

There could be a haddock-like approach where there is a third-party program that parses special commands and generates documentation, but I think with nixexprs we can do better than that and store it directly as metainformation. That way it can even be used by tools like `nix-repl`.
A syntactic sugar version would be a haddock-like syntax built into the parser that is then stored as metainformation.

Example (syntax of course subject to debate):

``` nix
# | The actual default version of the haskellNG packages
haskellngPackages = haskell-ng.packages.ghc784.override { … }

# | My funny lambda function
myLambda =
  # ^ because it’s super it takes that as first argument
  super:
  # ^ give it packages and a name or anything really. Will use it, promise.
  { pkgs, name, … }:
    …
```

A thing that comes to mind with the aliases that are often defined and the propagation of attributes through re-definition is that it should be possible to display the inherited documentation, too.

Edit:
It might make sense to be able to document single attributes from input attrsets, too. I’m thinking about functions like [this one](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/default.nix#L84) where differences between e.g. `buildInputs` and `nativeBuildInputs` are not obvious. (Note that they are in fact documented, but [several lines down](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/default.nix#L143), between implementation noise; this took a rather long time to find).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7692
