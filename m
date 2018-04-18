From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Wed, 18 Apr 2018 01:54:31 +0000
Message-ID: <37252.c382219791@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#issuecomment-382219791
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of clarifications.

In
> I think `types-simple` should replace `types`
I mean that either `types-simple` should expose the merging NixOS modules would use, or `types` should `types-simple` for type checking.

In
> without duplicating already inferable information
and related I mean the following kind of duplication
```imaginary-typed-nix
option :: builtintypes.str
option = mkOption {
  merge = types.str.merge;
};
```
Similarly, in
> a semantically very different nix
and related I also mean that it's unclear how you would typecheck
```nix
{
  require = [
    <module that defines `option`>
  ];

  config = {
    option = value;
  };
}
```
without merging NixOS modules and nix (currently non-existent) modules into a single concept.

Also, an idea I wanted to use when I planned implementing pretty much the same thing: I planned to make `bool` into a non-mergable bool and split other uses into `types.any` and `types.all` since `bool` has two different monoids. E.g. you would then use `all` for normal `enable` options (because if somebody disabled it, they probably know what they are doing, why make them use `mkForce`?) and `any` for security-related options (because to make things insecure everyone should agree).
