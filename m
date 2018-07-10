From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I don't believe super in extends is the unmodified input
Date: Tue, 10 Jul 2018 03:19:19 +0000
Message-ID: <15280.c403686964@nixpkgs.nixlore.dev>
In-Reply-To: <15280@nixpkgs.nixlore.dev>
References: <15280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15280#issuecomment-403686964
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 @nbp Seems [this definition of `extends`](../blob/9371f6ad37accdb843958fe4aee54d9eec10e027/lib/fixed-points.nix#L44)
```
extends = f: rattrs: self: let super = rattrs self; in super // f self super;
```
 wound up being [used in the overlay system too](../blob/9371f6ad37accdb843958fe4aee54d9eec10e027/pkgs/top-level/stage.nix#L166) and it is causing me some grief again.

The issue is as before.  The `super` package set is closed over the final package set.  This means that all overrides are seen in the `super` package set by all packages except the overridden one.  That is, say I have two packages `main` and `dependent`, where `main` is used to build `dependent`.  Then, if I override `main`, I also override the `main` used to build `super.dependent`.

1. `super.main` is the original `main`
2. `super.dependent` is a new `dependent` built with the new overridden `main`

This is not what you would expect as you think of `super` as the packages before my changes.  It gets even stranger if I override `dependent` as well.  Then

1. `super.main` is the original `main`
2. `super.dependent` is a new hybrid `dependent` lacking it's own overrides but being built against the new overridden `main`

This means it is not too difficult to introduce surprising infinite loops through hidden package dependencies.  The particular one I just ran into is

1. I'm trying to override the `mesa*` packages to provide an automatic `virtualglLib` wrapper, but
2. `virtualglLib` depends on `mesa*` directly and indirectly through it's dependencies, so
3. it creates a loop as the new `mesa*` packages depend on the old `virtualglLib` which depends directly and indirectly on the new `mesa*` packages, and
4. the only way to break this is to track down every dependency that uses `mesa*` and override them to user `super.mesa` and then all the packages between them and `virtualglLib` to propagate it.

It is pretty crippling.  I would like to propose maybe it would be possible to consider closing `super` over `super` and not the final package set.

Cheers!  -Tyson
