From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-addon-nix seems to no longer work with neovim
Date: Fri, 01 Feb 2019 20:37:58 +0000
Message-ID: <54585.c459859907@nixpkgs.nixlore.dev>
In-Reply-To: <54585@nixpkgs.nixlore.dev>
References: <54585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54585#issuecomment-459859907
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recommend git bisect to see what broke it.

VAM uses vim-pi (vim package index) to install packages.
But it should not be related to nix other than there was a viml function getting dependencies out of vim-pi writing hackish .nix file contents.

neovim has some code to generate interface .vim files or such (commands/mappings lazy load stuff).
And it looks like the code above eventually runs and generates such. I don't use neovim much.

vim-addon-nix eventually pulls some dependencies such   "dependencies" : { "vim-addon-mw-utils": {}, "tlib": {}, "vim-addon-actions": {}, "vim-addon-completion": {}, "vim-addon-goto-thing-at-cursor": {}, "vim-addon-errorformats": {} },

which also could cause the failure. But I don't see how they are related to the derivation
All those plugins are simple plugins basically archives without code to be executed.
```
let nixkgs = import <nixpkgs> {};
in nixpkgs.neovim
```
put such in ./test.nix then run nix-build ./default.nix and use git bisect.

If missing HOME is the problem then just mkdir -p fake-home. export HOME=`pwd`/fake-home in a setup hook and retry. This would be most simple.
