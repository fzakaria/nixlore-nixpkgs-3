From: "LovingMelody" <LovingMelody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a single vim plugin infrastructure
Date: Sun, 01 Dec 2019 17:14:08 +0000
Message-ID: <56338.c560132833@nixpkgs.nixlore.dev>
In-Reply-To: <56338@nixpkgs.nixlore.dev>
References: <56338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56338#issuecomment-560132833
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do believe that the greater vim community has been open to a single package manager for quite some time.  I have been using vim-plug as it has made lazy loading easy for me. Some of the conditions that I would define can be safely assumed by Nix such as having python3-pynvim, there are still others that I cannot handle with just Nix:
 `vim-tmux` - load if the $TMUX environment variable is set
`codi.vim` - load on `:Codi` command
While I am sure these kinds of can be done in pure vim-script and I could just the built-in plugin manager, the appeal of using some popular plugins such as vim-sensible is to avoid re-inventing the wheel. I believe a similar position should be taken with plugin managers. If the vim-plug tool on Nix supports these, please add it to the wiki.
