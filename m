From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: refactor, add options; tor-browser: package a version directly usable via nix
Date: Sat, 29 Apr 2017 21:25:44 +0000
Message-ID: <24733.c298195571@nixpkgs.nixlore.dev>
In-Reply-To: <24733@nixpkgs.nixlore.dev>
References: <24733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24733#issuecomment-298195571
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That piece goes here.

> Speaking of what to use — I agree with your point in the FF PR about
> running browsers in separate UIDs; I would actually prefer running
> different browser windows in separate UIDs, but some changes in Gecko
> break SlimerJS, I am not sure if there are more breaking changes to
> come, and a new Firefox instance with a fresh profile takes some time
> to start. Is there any better way to do lightweight Gecko than what
> SlimerJS does (using WebKit and Blink seems to be a contribution to
> the establishment of «IE 6.0» 2.0, which I would prefer to avoid)? Or
> maybe I just miss a way to build a Firefox instance with
> heavy-at-start-up features removed.

If SlimerJS only needs XUL to work (I hope it does) you can try building
only the XUL part and see if that helps.

See `./configure --help` in nix-shell for this derivation.

On a philosophical level, I wholeheartedly agree, but are there any
options that don't require months of human time to do and years to
maintain? I naively hope that Servo is going to be better.
