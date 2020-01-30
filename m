From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [wip] nixos/lsb.nix: init
Date: Thu, 30 Jan 2020 02:48:50 +0000
Message-ID: <78798.c580059834@nixpkgs.nixlore.dev>
In-Reply-To: <78798@nixpkgs.nixlore.dev>
References: <78798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78798#issuecomment-580059834
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an interesting module and I can see how it can be useful for special cases. However this goes very much against the purity aspect of Nix. With such a module I can imagine such situations:
- Somebody with that option enabled packages a downloaded binary for nixpkgs, but they don't realize it uses these impure paths because it just works, resulting in it not working for everybody else
- Package repositories saying that people need to enable this option to have their package work on NixOS
- Troubleshooters saying people should enable this option to "fix" it, resulting in less people helping to fix impurities

As a NixOS user, the fact that /lib doesn't even exist is a thing I can say with pride, going against the global packages on almost every other distro. But with this option it kind of feels like giving up because it's not worth the effort to patch stuff. Next thing somebody adds to this module is a symlink `/{,usr/}bin -> /run/current-system/sw/bin`, and who knows what follows from that. I don't think going in this direction is a good idea.

Instead we should continue to push upstreams to not hardcode their paths, to make things configurable, maybe we can auto-patch things or use things like `buildFHSUserEnv` or `bubblewrap` to rewrite paths. That's the direction I'd like to go in.

So yeah I'm against having such a module in NixOS, but I think it would fit nicely into [NUR](https://github.com/nix-community/NUR)
