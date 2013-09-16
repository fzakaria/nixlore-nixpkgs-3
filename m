From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple backup test suite, bup: enable make test
Date: Mon, 16 Sep 2013 09:24:23 +0000
Message-ID: <967.c24497888@nixpkgs.nixlore.dev>
In-Reply-To: <967@nixpkgs.nixlore.dev>
References: <967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/967#issuecomment-24497888
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excerpts from Peter Simons's message of Mon Sep 16 11:06:19 +0200 2013:

> One thing that bothers me is that this patch introduces usage of the
> non-standard `versionedDerivation` mechanism into this expression for
> no apparent reason. 
> There is: Its easier to read because it explicitely shows which blocks
> of codes are shared for all versions. It can be refactored trivially and
> if that has to be done there is not that much to be rebuild?
> My impression is that the only unreadable piece of code is the patch
> phase which I copy pasted.

Keep in mind that enableParallelBuilding was highly "non-standard"
still I'd guess most users love it today.

But that's not the point. Please try building both versions once on your
machine to see whether the test suites pass - because one was causing
trouble on Hydra.

We can still discuss the style afterwards.

> Nix-specific, so I would prefer it to be incorporated into `bup`'s
> test suite upstream, rather to to apply this very complicated code to
> Nixpkgs.
> That simple bash based test suite is only a very basic sanity check
> testing large and small files. If this fails you really want to
> investigate. Currently bup and storeBackup use it (didn't the comments
> say so?). So no, feeding it upstream to bup is not an option because I
> thought we could implement it for all backup systems which can be found
> in nix over time.
> If you think this is wrong let me know.

I agree that it could be new "backup-testing" package which can be
installed individually.  Creating such might be a nice project for the
future. Right now I just need some kind of certainty that I can trust
the backup system - and if that's not "common sense" more people should
speak up and tell me.

Marc Weber
