From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.coc-nvim: 0.0.72 -> 0.0.73 (and change override)
Date: Mon, 06 Sep 2021 17:32:25 +0000
Message-ID: <64749.c913785319@nixpkgs.nixlore.dev>
In-Reply-To: <64749@nixpkgs.nixlore.dev>
References: <64749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64749#issuecomment-913785319
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gvolpe, I don't use Coc.nvim anymore since I upgraded to Nvim 0.5, so I'm not very familiar with how Coc related stuff is handled in `nixpkgs` anymore. I did just have a quick look though, and it looks like Coc.nvim itself is no longer using an override in `nixpkgs`. It looks like it's just updated automatically via being in the `vim-plugins-names` file: https://github.com/NixOS/nixpkgs/blob/a24f458578d1b9d0b82a8194d62f7d1983f16552/pkgs/misc/vim-plugins/vim-plugin-names#L484

So looks like updating should just require running the `update.py` script, and it looks like there's already a PR waiting to be merged that updates it: https://github.com/NixOS/nixpkgs/pull/136786/files#diff-b7a49d194ede1147f14a19a5be0875f0a7d9807db98d49602ec270e5ae44395cR714-R724
