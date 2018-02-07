From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: Fix #30902
Date: Wed, 07 Feb 2018 12:44:05 +0000
Message-ID: <34444.c363757615@nixpkgs.nixlore.dev>
In-Reply-To: <34444@nixpkgs.nixlore.dev>
References: <34444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34444#issuecomment-363757615
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could be wrong but I think evaluating all of nixpkgs is beyond our Borg friend's limits currently.

Large hydra evaluations specifically strip out a bunch of stuff to reduce memory, so it's not without precedent to find evaluating all the things a large task :).

That said, it may be worth quickly testing time/memory of a large evaluation before and after this change -- regressing too badly on this will negatively impact almost everyone and probably summon an angry mob.  But just be sure this doesn't 2x evaluation time or something :P.

Borg may want to use a larger heap, which I think is the usual way to workaround that error. I forget the environment variable name O:).

Not sure where previous discussion of this ended up, for example: https://github.com/NixOS/nixpkgs/pull/33747#issuecomment-357058857

Ideally of course we'd be constantly making evaluation faster using less memory :D.
