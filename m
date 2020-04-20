From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System git version suffix is not computed correctly when nixpkgs is a git worktree
Date: Mon, 20 Apr 2020 06:59:51 +0000
Message-ID: <48539.c616350988@nixpkgs.nixlore.dev>
In-Reply-To: <48539@nixpkgs.nixlore.dev>
References: <48539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48539#issuecomment-616350988
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this is still not working for me despite the changes in #77473 and #77704.

When I point my machine default.nix's "pinned" nixpkgs to `../nixpkgs/master` it correctly picks up the git revision from master and tells me it's going to build: `  /nix/store/v9k6crxi3rdax7m2i6ik2cz94gyazi2b-nixos-system-xeep-20.09.git.9c76aacaf2c.drv`

but if I point it at a worktree sibling dir `../nixpkgs/cmpkgs` (my default branch), then it winds up building `toplevel=/nix/store/816rcx4pbjf643bgpw9nlsynmyg05ra5-nixos-system-xeep-20.09pre-git`.

And "pre-git" is the default version suffix, as I understand it.
