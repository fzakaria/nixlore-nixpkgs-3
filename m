From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: Init various coc extension plugins
Date: Mon, 08 Jul 2019 18:25:45 +0000
Message-ID: <64426.c509338628@nixpkgs.nixlore.dev>
In-Reply-To: <64426@nixpkgs.nixlore.dev>
References: <64426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64426#issuecomment-509338628
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to chime in and say that I'd love to see `coc` extensions added to nixpkgs, in fact it's been on my list to see if I could figure out how to do it myself. 

As @teto notes, some of them will probably require unique overrides, and I think probably all of them that are actually extensions to `coc` (unlike `coc-denite`) will require an override in order to be properly installed. I expect the general overrides for each extension would be of the same form as the override for `coc-nvim` itself:
https://github.com/NixOS/nixpkgs/blob/5ded60dfc4178045ac6b11c3a49c404c0376449a/pkgs/misc/vim-plugins/overrides.nix#L113-L126

One issue that will almost certainly come up is that the overrides will be hard to keep in sync with the generated nix expressions whenever the vim plugins are updated. See PR #64411 by @teto, for an example.

Seems to me that the ideal longterm solution would be to have a separate script that generated the necessary nix expressions for `coc` extensions, but that seems like a lot of work.
