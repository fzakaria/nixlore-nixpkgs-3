From: "adithyaov" <adithyaov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add my .vimrc straight to config file?
Date: Fri, 22 Nov 2019 22:04:02 +0000
Message-ID: <26754.c557711541@nixpkgs.nixlore.dev>
In-Reply-To: <26754@nixpkgs.nixlore.dev>
References: <26754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26754#issuecomment-557711541
X-GitHub-Login: adithyaov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding to the previous comment, Below are my `default.nix`:
`default.nix`:
```
{ pkgs ? import <nixpkgs> {} }:

let config = {
        customRC = builtins.readFile ./nvimrc;
        packages.myVimPackage = with pkgs.vimPlugins; {
                start = [
                        vim-surround
                        haskell-vim
                        supertab
                        tabular
                        vim-gitgutter
                        syntastic
                        vim-airline
                        vim-airline-themes
                        ];
                };
        };
in
pkgs.neovim.override {
        vimAlias = true;
        configure = config;
}
```
`nix-shell default.nix` puts me in a custom environment but the options for neovim don't seem to get applied. Am I doing something wrong here?
