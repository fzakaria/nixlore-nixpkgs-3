From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add aggregate job for a forthcoming nixpkgs-darwin-unstable channel
Date: Tue, 11 Apr 2017 13:43:32 +0000
Message-ID: <24799.c293267369@nixpkgs.nixlore.dev>
In-Reply-To: <24799@nixpkgs.nixlore.dev>
References: <24799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24799#issuecomment-293267369
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, in principle I think that makes sense, and I'm definitely not sure that a channel is the best solution.

My fear is just the practice of it, given the way we work on the project. Often someone just wants to quickly bump a version of some tool/library, tests it locally on their own platform, and pushes it up. If I had a reasonable proposal to let a Linux user test on Darwin, I'd feel better about being "strict" about this sort of thing, but here's the scenario I fear:

1. Linux user A pushes random update to package P
2. Mac user B uses P on a daily basis and points out that the new version of P is now broken on Darwin
3. A tries some speculative fixes, trying to coax Hydra to build a new version properly on Darwin, but with feedback loops of several hours, it's pretty frustrating and doesn't get very far.
4. B does not have the skill to fix P (on average this is true; we have comparatively few actual maintainers of nixpkgs on Darwin), but is now sad that the package no longer works.

Now have two options:

1. We revert the update A made, which is sad for the community as a whole (and A will probably be frustrated after wasting time on it), but fixes B for now. Perhaps the revert could include a comment warning the next person to come along against updating without testing on Darwin. But even then, it's fairly rare for a Linux user to have access to a Darwin box to test on, so the comment might ask you to test on both systems but it's hard to.
2. We leave the update A made in place but tell B to pin nixpkgs against an older version that still works. A and B will now be on different versions but will both have working software.

TBC, I don't really _like_ either solution, but #2 feels less disruptive to users, and gives them an out. There's nothing stopping people who want or need to ensure that they have consistent versions on both Linux and Darwin from using the same channel on both, but now there's a "I'm just a semi-casual nixpkgs user on Darwin and really just want my packages to work reliably" option for Darwin folks as well. It's not quite a `nixpkgs-YEAR.MONTH`, but it's a step in that direction, I think.

Edit: I do think there's a nonzero (although not terribly high) chance that we could someday provide a somewhat functional lightweight Darwin build testing environment for Linux users, but until that day I don't think I can expect Linux folks to test on Darwin. The other way around is usually slightly easier, but still a pain and we haven't automated any of that stuff yet. I do think that's far more likely to become reality than the other direction.
