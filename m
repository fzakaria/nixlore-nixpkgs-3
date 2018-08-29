From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Wed, 29 Aug 2018 21:01:07 +0000
Message-ID: <45727.c417104467@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-417104467
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314

> anything is better than `null`

Oops, I missed those while skimmind through the thing. I wholeheartedly agree that no new `null`s should be introduced into package arguments. Those are cancer.

@matthewbauer

>> Since there's a demand now, let's just implement `meta.supported`.
>
> I think that's a bad idea. It doesn't make sense to put these things in meta in the first place. Let's just use ```any (x: x == stdenv.system) pkg.meta.platforms```. ```meta``` should avoid calculated values as much as possible.

It's lazy, though, so I don't think this argument works out. It might even be more efficient to keep it there, since nix does no common expression elimination itself. That needs to be measured, thought, I have no idea if one new thunk in `meta` would cost more than some `n` reevaluations of `any (x: x == stdenv.system) pkg.meta.platforms`.

@dezgeg

> With all that said, I got the impression from the people commenting on this (including me) that code of the form `any (x: /* something here */) libseccomp.meta.platforms` (or an equivalent helper function) would be either equivalent or better compared to `libseccomp.meta.available`.

I agree. I think that binding that expression to `meta.supported` would be cleaner, but I'm inclined to yield to a helper function like

```
withLibseccomp ? lib.isSupportedOnTheHostPlatform libseccomp
```

(with a better name that eludes me ATM).

--

Thinking some more about this, I'm pretty sure that doing the `meta.supported` thing will make memory consumption go up a little, so a helper function is probably a better choice, considering current problems with #38635.
