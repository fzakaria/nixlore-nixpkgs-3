From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove huge packages
Date: Wed, 02 Jan 2019 18:13:09 +0000
Message-ID: <53092.c450938933@nixpkgs.nixlore.dev>
In-Reply-To: <53092@nixpkgs.nixlore.dev>
References: <53092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53092#issuecomment-450938933
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: on removing unused patches and etc, I'm sure there are a bunch more of these there.

But I don't understand what the reasoning behind removing packages (or moving them to a separate repo) is. Even for the broken ones.

Say you moved nixified MELPA to NUR or whatnot. The cons I see (lower discoverability; the resulting pressure to never change anything in `stdenv` and other commonly shared infra; things like OfBorg and `nix-review` losing their effectiveness; and so on), but what are the pros (except saving mere 6 megs of space from the working tree, which is almost nothing anyway and your git history will have it all saved forever anyway; if anything, you will use _more_ space by moving things between repos; and note that you don't evaluate these things if you don't use them anyway)?

If something is bothering Hydra - let's disable it. If different people want different sets (like I do) let's merge something like #45841 and get happy.

I feel fine with removing broken packages only when they stop _evaluating_ (which rarely ever happens now thanks to OfBorg) and there was a long period with no interest in fixing them before that. Otherwise, removing stuff only makes it harder to rediscover and fix later.

Removing working stuff should be a complete no-no, IMHO.

If anything, I would love nixpkgs to provide nix recipes for everything, even some obscure not really UNIXy stuff. E.g., I'd very much like FDroid to be using nixpkgs, because while they say they build things from source, in fact, very often they don't: a lot of build scripts there do non-pure things like `wget`, and replicating those builds is hard.

I say, let's add more shit nobody wants to build by hand to nixpkgs. Removing things that worked before or almost work now is counterproductive, IMHO.
