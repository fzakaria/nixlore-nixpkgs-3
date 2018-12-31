From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vim-plugins: vim-ensime python dependencies not available
Date: Mon, 31 Dec 2018 12:05:18 +0000
Message-ID: <34340.c450638454@nixpkgs.nixlore.dev>
In-Reply-To: <34340@nixpkgs.nixlore.dev>
References: <34340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34340#issuecomment-450638454
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is handled for [neovim](https://github.com/NixOS/nixpkgs/blob/42575040fc64c1f5560c1cd1d1fdf0fd5e5d4b49/pkgs/applications/editors/neovim/wrapper.nix#L43). In contrast vim [just uses a bare python without plugins](https://github.com/NixOS/nixpkgs/blob/42575040fc64c1f5560c1cd1d1fdf0fd5e5d4b49/pkgs/applications/editors/vim/configurable.nix#L155).

It should be relatively easy to port the code from neovim to vim. However I'm a bit confused why the vim derivation only has python2 *or* python3 support while neovim can support both. I'm not sure if there is some fundamental limitation or it was just done that way because it was easier at the time.
