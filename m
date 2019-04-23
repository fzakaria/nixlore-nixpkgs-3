From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers/scripts/update.nix: Add support for auto-commiting changes
Date: Tue, 23 Apr 2019 13:52:13 +0000
Message-ID: <59372.c485811938@nixpkgs.nixlore.dev>
In-Reply-To: <59372@nixpkgs.nixlore.dev>
References: <59372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59372#issuecomment-485811938
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this out and it seems to work, didn't seem to take a huge a amount of time compared to the previous version. It did get stuck on one update for a while, though I think that could happen before too.

One issue, I had to run `git worktree prune` after aborting an update once as the updater tried to reuse a non-existing worktree. Are we cleaning up properly on exit/start?
