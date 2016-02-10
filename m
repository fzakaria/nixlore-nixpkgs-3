From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: tag all channel releases in nixpkgs-channels repo (example: nixos-unstable-20160122-1505)
Date: Wed, 10 Feb 2016 10:28:38 +0000
Message-ID: <12548.c182299931@nixpkgs.nixlore.dev>
In-Reply-To: <12548@nixpkgs.nixlore.dev>
References: <12548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12548#issuecomment-182299931
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if `git notes` could be used for this. It allows attaching arbitrary metadata to a commit (like "this commit is a channel release") without changing the commit itself. Then you could enumerate the channel releases by doing something like `git log --grep is-channel-release`.

The downside to @vcunat's idea (if I understand it correctly) is that the channel branches wouldn't correspond exactly to their source branches in the `nixpkgs` repo anymore, since they would have a bunch of merge commits for every channel update. Not sure if that might cause problems (e.g. with rebasing).

Updating the `nixos-channels` repo is done from this script: https://github.com/NixOS/nixos-channel-scripts/blob/master/mirror-nixos-branch.sh#L123
