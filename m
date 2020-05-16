From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell/generic-builder.nix: Fix C lib multiple inclusions
Date: Sat, 16 May 2020 01:35:44 +0000
Message-ID: <87881.c629569696@nixpkgs.nixlore.dev>
In-Reply-To: <87881@nixpkgs.nixlore.dev>
References: <87881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87881#issuecomment-629569696
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth @peti Thanks for these detailed explanations!

There is one other question I had from #84985 (that also applies here):  What would happen if a Haskell library depended on two different C libraries that happened to have the same name?

For instance, what if my Haskell library `mmmonad` depended on the following two packages:

- the Haskell package `ffffunctor`, which uses a C library called `libfoobar.dylib`
- the Haskell package `aaaaplicative`, which uses a _different_ C library that also happens to be called `libfoobar.dylib`

Reading the code in this PR, it appears that the first `libfoobar.dylib` would be overwritten by the second `libfoobar.dylib`?  In this case, maybe `mmmonad` wouldn't be able to correctly link to `ffffunctor`'s `libfoobar.dylib` (since it has been overwritten).

I was thinking this would be a problem, but maybe I'm interpreting the code incorrectly?

In either case, I imagine it is pretty unlikely we run into this error, since different C libraries will probably (hopefully?) have different names.
