From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a single vim plugin infrastructure
Date: Tue, 14 Jul 2020 13:41:01 +0000
Message-ID: <56338.c658185983@nixpkgs.nixlore.dev>
In-Reply-To: <56338@nixpkgs.nixlore.dev>
References: <56338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56338#issuecomment-658185983
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still important to me.

I read through the most recent comments here and with regards to

> To move forward I think it makes sense to create a list of 'features we want' 

Wouldn't the goal of the Vim/Neovim infrastructure in Nix be simply to make the necessary `runtimepath` adjustments to work with the native package solution that both editors nowadays offer? I'd personally consider anything above that a cherry on the cake thing. For example, it's nice if a plugin manager handles generating helptags for you, but every feature that is added needs to be tested and supported and once something is there it's hard to remove.

This is of course just my personal opinion but I'd focus on delivering the minimum functionality to make most plugins work and by work I mean Vim/Neovim are aware of the plugin, either by loading it as a `start` plugin or by making it available through `packadd` as an optional plugin. It's probably obvious that I don't know the full scope of what modern plugin managers do but it looks like [minpac](https://github.com/k-takata/minpac/blob/master/autoload/minpac/impl.vim) for example isn't doing a whole lot.

I hope I don't come across as ignorant of all of the work put into the ecosystem here and all the posts written on this topic, I'm infinitely thankful for all the work that's been done on Vim/Neovim in Nix
