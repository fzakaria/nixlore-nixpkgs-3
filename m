From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove torch and related packages
Date: Sat, 28 Mar 2020 03:30:42 +0000
Message-ID: <83568.c605388220@nixpkgs.nixlore.dev>
In-Reply-To: <83568@nixpkgs.nixlore.dev>
References: <83568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83568#issuecomment-605388220
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the idea is to check in something in the top-level `aliases.nix`, like this:
> https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/aliases.nix#L51
> 
> So that if an unsuspecting user goes to try to do something like `nix-build -A torch`, they will get the alias telling them it was deleted rather than an attribute not found error.
> 
> Is that right @worldofpeace? In this particular case I think we'd be fine with or without the aliases, since it's been broken for a long time and upstream died out years ago by the looks of it, so there probably won't be many users trying it out.

Yes, that is spot on. Considering it has died out for years a silent removal could be ok. But in a general sense, the silent removal of anything usually upsets end users.
