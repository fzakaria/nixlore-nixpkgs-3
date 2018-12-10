From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide GHC builds with dwarf support enabled
Date: Mon, 10 Dec 2018 21:22:23 +0000
Message-ID: <51202.c445978291@nixpkgs.nixlore.dev>
In-Reply-To: <51202@nixpkgs.nixlore.dev>
References: <51202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51202#issuecomment-445978291
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fetched patch here is buggy due to `autoconf` not telling us that there's a syntax error.

See `#ghc` discussion:

> **nh2:** bgamari: when I compile ghc with `--enable-dwarf-unwind` and get `checking for dwfl_attach_state in -ldw... yes`, but `ghc --info` still shows `("RTS expects libdw","NO")`, is that OK?
> **nh2:** I built a dwarf-enabled ghc on nix and got the output but the final binary still says NO
> **bgamari:** nh2, doesn't sound good
> **bgamari:** hmm
> **nh2:** bgamari: I also cherry-picked the patch from 3 days ago, it complained as expected when elfutils wasn't there, hmm
> **nh2:** bgamari: this is 8.2.2 btw, is there anything special to this one that might make it not work?
> **bgamari:** not that I can recall
> **nh2:** bgamari: this file https://github.com/ghc/ghc/blob/ghc-8.2/compiler/ghc.mk#L106 where does that generated into? I want to check in the build dir what it says there
> **nh2:** bgamari: I have this:
> **nh2:** /tmp/nix-build-ghc-8.2.2.drv-0/ghc-8.2.2/compiler/stage1/build/Config.hs:cGhcRtsWithLibdw      = False
> **nh2:** should it be False for stage1 or should it already be True here if I pass --enable-dwarf-unwind?
> **bgamari:** nh2, iirc the relevant files are mk/config.mk.in and  settings.in
> **harpocrates:** nh2: just looking at the code, --enable-dwarf-unwind wont necessarily make "GhcRtsWithLibdw=YES"
> **harpocrates:** See https://github.com/ghc/ghc/blob/699e507237ccda65fe9f37651d2358129390e2de/mk/config.mk.in#L409
> **bgamari:** right
> **harpocrates:** (And yeah - maybe that should lead to some warning)
> **bgamari:** T8353 seems to fail rather strangely on my machine
> **bgamari:** some fraction of the time part of the error message just vanishes
> **nh2:** uh, there's `UseLibdw='NO'` in my `config.log`, how comes?
> **nh2:** harpocrates: I don't get it, I have your patch picked, it says `checking for dwfl_attach_state in -ldw... yes`, and nevertheless I have `UseLibdw=NO`
> **harpocrates:** Yeah, I'm looking at the code trying to figure out how this could happen
> **nh2:** harpocrates: I see there's [UseLibdw=NO] before the closing `)` of `AC_ARG_ENABLE(...`,  what does that do? Is it an argument to AC_ARG_ENABLE?
> **bgamari:** nh2, the joy of autoconf :)
> **harpocrates:** nh2: yeah, that should be the case for if "--enable-dwarf-unwind" is not specified
> **nh2:** bgamari: I think autoconf is total garbage btw, it makes problems in every project I've been part of, it never works (because one cannot use it correctly) and is such a time sink that it would have been faster to write custom feature detection scripts almost every time :/
> **nh2:** harpocrates: does that not need a comma before it?
> **nh2:** harpocrates: the other uses of `AC_ARG_ENABLE` have two `,` between the ()
> **harpocrates:** Oh gosh.
> **nh2:** bgamari: that's what I mean

There's a `,` missing at the end of https://github.com/ghc/ghc/commit/cb882fc993b4972f7f212b291229ef9e9ade0af9#diff-67e997bcfdac55191033d57a16d1408aR1253.

`autoconf` happily accepts the syntax error and continues with `UseLibdw='YES'` in `config.log`.
