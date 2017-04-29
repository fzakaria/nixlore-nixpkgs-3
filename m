From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: refactor, add options; tor-browser: package a version directly usable via nix
Date: Sat, 29 Apr 2017 17:09:27 +0000
Message-ID: <24733.c298181448@nixpkgs.nixlore.dev>
In-Reply-To: <24733@nixpkgs.nixlore.dev>
References: <24733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24733#issuecomment-298181448
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a lot better to be able to configure on compile time rather than relying on a ~200 lines userPrefs.js to disable all this nasty stuff.

Yes. Also would be nice if someone implements something like
`firefoxWithPackagesAndPrefs` on top of this for nix-managed addons and
userPrefs.js.

>> Fixed? IMHO those remarks are pretty remarkable, because they made me
>> look at what Firefox sends for "telemetry" with mitm-proxy and gasp a
>> little.
>
> I'm 100% with you on this but source should be as impartial as possible.

Its hard to be impartial with all that mass surveillance stuff. Either
you honestly describe what the option does or you don't. Anyway, I
removed that "honest doc" commit from this PR. Whatever. It's now gone
back to being private to SLNOS.

I applied new master patches on top, fixed conflicts, rebased onto
master and pushed.

It evaluates, but I haven't waited for it to go through the whole build
sequence yet and its a low priority rebuild for me since tor-browser has
no new patches applicable to this build and I have a bunch of other
stuff to rebuild.

Since Travis won't be able to build this you can either wait a couple of
days till my queue reaches this job, or check it yourself.
