From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: generalize beam related interpreters and packages
Date: Mon, 25 Jul 2016 15:22:19 +0000
Message-ID: <17240.c234986029@nixpkgs.nixlore.dev>
In-Reply-To: <17240@nixpkgs.nixlore.dev>
References: <17240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17240#issuecomment-234986029
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 This is great. I have a branch supporting R19 and I was just lamenting over the copy/paste duplication. I would strongly suggest that you split the refactoring and the version upgrade into separate commits, preferably even separate PRs. Those changes are orthogonal to one another and should be review separately. 

With the refactoring please run `nix-shell -p nox --run "nox-review wip"` thats critical here. There was a recent upgrade to Elixir 1.3 that someone failed to run that for and it broke a fair amount of stuff. I am still in the process of getting all that fixed. I would love if I didn't have to clean up a mess like that again.
