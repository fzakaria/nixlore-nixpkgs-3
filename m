From: "patrl" <patrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ssb: add build dependency
Date: Tue, 30 Oct 2018 17:49:08 +0000
Message-ID: <49473.c434403369@nixpkgs.nixlore.dev>
In-Reply-To: <49473@nixpkgs.nixlore.dev>
References: <49473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49473#issuecomment-434403369
X-GitHub-Login: patrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cryptix yeah, the git-ssb issue had occurred to me. Naively I thought that what we want is a git fetcher for nix that supports the ssb protocol, which itself would need to be built on top of git-ssb.

I'm also interested in how we should package scuttlebot modules. The current situation isn't ideal, since if the version of `node` on the path doesn't match the version used to built scuttlebot, then modules installed via `sbot module.install` won't work. Maybe we should open a new issue to discuss this?

For reference, the implementation details for the built-in fetchers can be found [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L194). Looks like implementing a fetcher for git-ssb shouldn't be too complicated. Ultimately, it would also be nice to have a fetcher for the dat protocol. It looks like there's already a fetcher for ipfs, although I haven't tried it.

EDIT: Nevermind, after reading up on ssb-npm, I see what the issue is. It's going to be a real pain integrating this into the nix infrastructure.
