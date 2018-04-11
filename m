From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim pager prevents the automatic update of plugins requires typing
Date: Wed, 11 Apr 2018 09:29:57 +0000
Message-ID: <38748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38748
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried adding 3 new vim plugins https://github.com/teto/nixpkgs/tree/vim-gutentags by running the command advised in `pkgs/misc/vim-plugins/default.nix`:
`nix-shell -I nixpkgs=. -p vimPlugins.pluginnames2nix --command "vim-plugin-names-to-nix </dev/null"`
but vim pager keeps asking for input:
```
fetching git://github.com/junegunn/vim-easy-align
-- More --
fetching git://github.com/thinca/vim-ft-diff_fold
-- More --
fetching git://github.com/lambdalisue/vim-gista
-- More --
fetching git://github.com/airblade/vim-gitgutter
-- More --

```
I don't believe this is the expected behavior ? Maybe a flag should be passed when starting vim to ensure pager doesn't wait for input (or use a stock vim).

Not sure who to ping ? /cc @MarcWeber

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38748
