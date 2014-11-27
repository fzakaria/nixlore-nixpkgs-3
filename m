From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] Add an option to build externally Haskell libraries bundled with GHC
Date: Thu, 27 Nov 2014 11:48:06 +0000
Message-ID: <5134.c64780703@nixpkgs.nixlore.dev>
In-Reply-To: <5134@nixpkgs.nixlore.dev>
References: <5134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5134#issuecomment-64780703
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only that; check the first commit -- the main change happens there.
Upd: Quite a hack indeed -- I've done this to check on Hydra and show what packages need changes to build at all and with what problems, in no way we should do it like this. `enableCheckPhase = false` would be one of the options -- it would be somewhat crude (many packages can still test themselves), but well, given that `doctest` is the only big problem for now, this can work.
Another thing this patch does is `jailbreak`ing some packages to work with new mtl -- is this okay?

If you're okay with `enableCheckPhase = false`, let's just do that.

27 ноября 2014 г. 12:08:20 GMT+03:00, Peter Simons notifications@github.com пишет:

> > This allows one to set config.haskell.buildCoreLibraries, which
> > builds updated versions of some libraries bundled with GHC from
> > Hackage. 
> 
> This description seems a wee bit misleading, no? The patch doesn't
> build any updated core libraries, it just disables the `check` phase of
> many other packages to avoid the `doctest` dependency, which would
> otherwise refer to the core package `transformers`. That seems like
> quite a hack!
> 
> Besides, wouldn't it be much easier to just instantiate the whole
> `haskell-packages.nix` set with `enableCheckPhase = false`?
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/5134#issuecomment-64763100

## 

Nikolay.
