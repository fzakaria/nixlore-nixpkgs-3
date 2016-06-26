From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: mod management via nix
Date: Sun, 26 Jun 2016 15:49:20 +0000
Message-ID: <16516.c228607714@nixpkgs.nixlore.dev>
In-Reply-To: <16516@nixpkgs.nixlore.dev>
References: <16516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16516#issuecomment-228607714
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I probably read that weeks ago and totally forgot about it. Yeah, that's probably superior for setting up mods for the graphical client, but the benefit of this way is that it also works for deploying a headless/dedicated server, and will make such deployments trivial once I make a few changes to the nixos module.

I mostly did this as an exercise after I saw that Factorio's mod fetching and dependency tracking were problems the nix package manager was perfectly suited to solving. With a little more polish and testing on Linux+nixpkgs, I think these changes help make a compelling case for the use of nixpkgs to expediently install Factorio + mods in Linux. My objective is to get it down to a simple .nixpkgs/config.nix + a couple one-liners to install everything.

Come to think of it, I've no idea how many people actually use nix for Factorio. Is there any possibility of getting stats off of cache.nixos.org? Is the factorio package not cached because of the nonfree license though?
