From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers/scripts/update.nix: Add support for auto-commiting changes
Date: Mon, 29 Apr 2019 15:07:52 +0000
Message-ID: <59372.c487618036@nixpkgs.nixlore.dev>
In-Reply-To: <59372@nixpkgs.nixlore.dev>
References: <59372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59372#issuecomment-487618036
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean that only single update script was running at the time?

I think it all the other threads were done, think it was just one update that was stuck a while, probably unrelated.

> The context manager cleans worktrees once it finishes and should do the same even when exception occurs

Yeah, the directories in tmp were gone, but git still had references to them, it looked like the update script tried to reuse them and failed since they were no longer there. I might've pressed ctrl-c twice, killing the cleanup before it was entirely done though.

> Also should the commit flag default to true?

I wouldn't mind, it's just as easy (if not easier) to deal with the commits as un-committed changes in the worktree.
