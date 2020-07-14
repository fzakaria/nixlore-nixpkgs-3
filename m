From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-addon-nix seems to no longer work with neovim
Date: Tue, 14 Jul 2020 11:42:55 +0000
Message-ID: <54585.c658133008@nixpkgs.nixlore.dev>
In-Reply-To: <54585@nixpkgs.nixlore.dev>
References: <54585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54585#issuecomment-658133008
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same with https://github.com/neovim/nvim-lsp/  see this [issue](https://github.com/neovim/nvim-lsp/issues/160)

I don't have any in depth knowledge of Nix but my 2 cents would be that starting Neovim for the build might not be a good idea in the long run. Many plugins will want to create folders, often for good reasons and following XDG best practices. But right now these plugins can then never be loaded for `start` and only for `opt`, which might be acceptable in certain cases but is not really a good overall solution.

Maybe it's worth revisiting if the manifest generation is worth keeping https://github.com/NixOS/nixpkgs/issues/54585#issuecomment-459862706 because it seems to me that a few more manual steps would be better than the current status
