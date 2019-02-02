From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-addon-nix seems to no longer work with neovim
Date: Sat, 02 Feb 2019 15:15:40 +0000
Message-ID: <54585.c459972892@nixpkgs.nixlore.dev>
In-Reply-To: <54585@nixpkgs.nixlore.dev>
References: <54585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54585#issuecomment-459972892
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/MarcWeber/vim-addon-vim2nix This is the tool I wrote back then honoring dependencies.
I lost scope. If people mix and match things now .. 
Yes of course we can patch the install routine adding a hard failure saying 'dependency X not found.

its trivial -> The .vimrc I showed has a function tilling VAM about the location of a plugin. If it doesn't exist echoe and make vim exit with exit code ?
https://stackoverflow.com/questions/43113569/how-to-close-vim-editor-with-non-zero-return-value

https://mawercer.de/tmp/tmp/sample.vim
-> Vim plugin location

However after installing :ActivateAddon allows laziy installing plugins and make it work.
So maybe we should also test for /homless-shelter to exist or $out to understand whether its a nix build?

Thus if $out != "" && plugin_not_registerered then show error?
