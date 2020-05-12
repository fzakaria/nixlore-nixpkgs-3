From: "mitchellh" <mitchellh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils: customize accepts alternate {g}vimExecutable value
Date: Tue, 12 May 2020 20:46:00 +0000
Message-ID: <87639.c627584410@nixpkgs.nixlore.dev>
In-Reply-To: <87639@nixpkgs.nixlore.dev>
References: <87639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87639#issuecomment-627584410
X-GitHub-Login: mitchellh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I use Nix on darwin and use MacVim. MacVim uses "mvim" as the shell executable to launch the GUI version. I want to wrap `pkgs.macvim` with `vimUtil.makeCustomizable` so I can customize the vimrc but this doesn't work because of the hardcoded "vim" and "gvim" executables.
> 
> If an installation of gvim and macvim are mutually exclusive, then it may also make sense for the macvim package to also export a `gvim` alias/symbolic link to mvim. I don't really use mac, so I'm not 100% sure.
> 
> This could be similar to `viAlias` that exists for neovim which create symlinks in the underlying neovim package https://github.com/rycee/home-manager/blob/e9945ee6eefee0e261fe4d5b3a7c5de4f0f8d91b/modules/programs/neovim.nix#L42

Ah! So MacVim does BOTH so it supports gvim already. But at least in circles I’m familiar with it seems more idiomatic on Mac to use “mvim”. So this is just trying to get nix to play nice with the idiom.

Hence that other comment of proposing maybe a new config to support multiple but that’d be a deeper change. 

I’m open to any of this
