From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor vim plugins: provide a function which can be used to install
Date: Sun, 30 Jun 2013 02:53:27 +0000
Message-ID: <698.c20241185@nixpkgs.nixlore.dev>
In-Reply-To: <698@nixpkgs.nixlore.dev>
References: <698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/698#issuecomment-20241185
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excerpts from lovek323's message of Sun Jun 30 04:36:55 +0200 2013:

> Sure. I think the canonical representation of available vim plugins is
> http://www.vim.org/scripts/
> Right. I patched www.vim.org to return a list of all packages found on
> that page. That list is retrieved by cron job and comitted to
> vim-addon-manager-known-repositories every couple of days automatically.

vim-addon-manager-known-repositories also knows about many plugins which
are only on github:
https://github.com/MarcWeber/vim-addon-manager-known-repositories/blob/master/db/scmsources.vim
(Every git url which is not associated to a vim script number).

> I'd be happy to work on an automated process for this, but I'm not
> sure about dependency management.
> The thing to do is:
> 1) get plugin source
> 2) evaluate addon-info.json (or the addon-info.json which is written by
> VAM, see previous scmsources.vim file and https://github.com/MarcWeber/vim-addon-manager-known-repositories/blob/master/db/patchinfo.vim)
> 3) turn this into nix and prefetch hashes etc.
> 
> You have an addon manager https://github.com/MarcWeber/vim-addon-manager
> Is there a way for us to use this and how complete is it?
> I hope the reply above is enough. If you find a better source tell me.
> 
> As far as whether it should be part of nixpkgs or an overlay -- we
> have python, ruby, node, haskell, etc.
> bullshit. You have _some_ python, ruby, node, haskell.

This has 40.000 ruby packages:
http://gitorious.org/nixpkgs-ruby-overlay
http://gitorious.org/nixpkgs-ruby-overlay-specs

This has almost all hackage (haskell):
http://www.vim.org/scripts/script.php?script_id=3259
(only latest versions mostly)

First give VAM a try, then judge whether its worth to duplicate all this
work at this moment.

I'd welcome you to write up a web application which does
steps 1) 2) 3) for all vim plugins having a simple interface
submit new vim plugin [git or mercurial url], but that's another story.

vim.org/scripts has some flaws, eg ratings got abused many times in the
past. Maintainers are gone and much more. As "foreign" user you cannot
comment on a plugin - eg tell the world that you extended it in some way
etc.

I think this all can be improved much. Then if you have the prefect list
which is editable online you can derive the
vim-addon-manager-known-repositories information from it as well as nix
code. That's what I wouldu consider "perfect", but I don't have the
resources at the moment to get it done. However I want you to know that
before getting started.
