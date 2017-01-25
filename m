From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add asOf helper
Date: Wed, 25 Jan 2017 19:11:12 +0000
Message-ID: <22058.c275203024@nixpkgs.nixlore.dev>
In-Reply-To: <22058@nixpkgs.nixlore.dev>
References: <22058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22058#issuecomment-275203024
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the feature @copumpkin described would be amazing for my workflow.  I build over 2,000 packages in my main environment, and it's very hard to keep all of these working when other Nixers don't do their primary testing on Darwin.  Sure, Hydra catches it and eventually they get fixed, but much of the time, *something* in that set of 2,000 breaks, forcing me to delay updating until Hydra catches up. Thus, my complaints in ##nix-darwin.

If I could "freeze" the broken packages during an upgrade attempt, and then unfreeze them a few days later, it would be a much, much better solution than what I do now: which is to hack nixpkgs to undo whatever change broke those packages -- if I even can.  Plus, if I have something important coming up, like a demo at work, I could freeze the relevant packages without having to freeze the entire system.

I would rank such a feature very high on my wishlist; but the tarball importing @edolstra suggests is not something I'd use.  It sounds much too brittle and manual, compared to what @copumpkin has proposed.
