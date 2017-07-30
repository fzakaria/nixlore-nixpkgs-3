From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add docFn to lib, to automatically generate documentation for lib functions
Date: Sun, 30 Jul 2017 21:53:15 +0000
Message-ID: <23505.c318932390@nixpkgs.nixlore.dev>
In-Reply-To: <23505@nixpkgs.nixlore.dev>
References: <23505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23505#issuecomment-318932390
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know, this approach strikes me as too much magic. Values really should not produce different results depending on how they're evaluated (i.e. the `x` in the expression `x y` can now mean something different than the `x` in `x.y`). I'm not super fond of `__functor` for that reason.

An approach that doesn't rely on __functor would be something like:
```
id =
  { docString = "bla bla...";
    examples = [ ... ];
    implementation = x: x;
  };
```
and do a `mapAttrs (n: v: v.implementation)` in `lib/default.nix`.
