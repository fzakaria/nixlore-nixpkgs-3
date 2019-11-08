From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Fri, 08 Nov 2019 16:59:01 +0000
Message-ID: <66978.c551907657@nixpkgs.nixlore.dev>
In-Reply-To: <66978@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#issuecomment-551907657
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally I'd like it if every commit is one that won't trip up anybody when bisecting.

That does kind of just sound like a single commit for the whole thing I guess, though I can't quite make sense of applying that logic here. If someone isn't using the module, it won't trip them up. If they are, they would necessarily start bisecting with a known good commit that's at least from the head of this branch (or point at which this is merged) regardless of whether it's one commit or many, because it wouldn't exist in a state they could have used it otherwise.

> So that in all of them eval still succeeds, the manual build successfully and things like that.

To my knowledge they are currently like that, though each commit adds a particular feature (excluding the commits from the prior PR).

> So I'd do one commit for adding maintainer, one for the *-init.nix module, one for the *-config.nix and one for *-image.nix.

That does seem simplest, though I'm not very comfortable with messing with someone else's history...
