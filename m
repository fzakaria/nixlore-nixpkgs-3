From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils.vimrcFile: fixes packpath order
Date: Fri, 21 Feb 2020 07:37:25 +0000
Message-ID: <78385.c589535489@nixpkgs.nixlore.dev>
In-Reply-To: <78385@nixpkgs.nixlore.dev>
References: <78385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78385#issuecomment-589535489
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvolosatovs After further investigating this I think your expectations are wrong.
This works exactly like placing that `customRC` in your `.config/nvim/init.vim` and having `coc-nvim` in  `./config/nvim/pack/myVimPackage/start/coc-nvim`. The vimrc loads first and even if the plugin is in `start` you can't call functions from it there as it is not yet loaded. You can use a `AutoCmd` to configure the plugin or `let g:coc_user_config = ...`.

Please note the goal of this PR is not to have `packages.packageName` work like `plug.plugins`. The goal is to have packs work like they do when loaded from defaults dotfiles paths.
