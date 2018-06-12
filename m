From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim_configurable: custom buildInputs not on PATH
Date: Tue, 12 Jun 2018 09:18:35 +0000
Message-ID: <41613.c396523731@nixpkgs.nixlore.dev>
In-Reply-To: <41613@nixpkgs.nixlore.dev>
References: <41613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41613#issuecomment-396523731
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about [setting `$PATH` in `.vimrc`](https://github.com/ariutta/dotfiles/blob/8df730862bc3ca4961ad4026e1b671ab9f80aabe/custom/vim/.vimrc#L15)? The dependency paths can be [managed in `default.nix`](https://github.com/ariutta/dotfiles/blob/8df730862bc3ca4961ad4026e1b671ab9f80aabe/custom/vim/default.nix#L46). This way, Vim/Neoformat/Syntastic can still talk to the CLI tools, but they aren't added to `$PATH` outside Vim.
