From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add vim-visual-multi, fix order, update plugins
Date: Fri, 26 Apr 2019 00:55:02 +0000
Message-ID: <60202.c486887485@nixpkgs.nixlore.dev>
In-Reply-To: <60202@nixpkgs.nixlore.dev>
References: <60202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60202#issuecomment-486887485
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the report from nix-review:
```
Result of `nix-review pr 60202` [1](https://github.com/Mic92/nix-review)
<details>
  <summary>16 package were build:</summary>

  - vimPlugins.nerdtree (vimPlugins.denite-nvim ,vimPlugins.The_NERD_tree ,vimPlugins.vim-airline ,vimPlugins.vim-fugitive ,vimPlugins.vim-polyglot ,vimPlugins.vim-rhubarb ,vimPlugins.youcompleteme)
  - vimPlugins.YouCompleteMe (vimPlugins.denite-nvim ,vimPlugins.The_NERD_tree ,vimPlugins.vim-airline ,vimPlugins.vim-fugitive ,vimPlugins.vim-polyglot ,vimPlugins.vim-rhubarb ,vimPlugins.youcompleteme)
  - vimPlugins.airline (vimPlugins.denite-nvim ,vimPlugins.The_NERD_tree ,vimPlugins.vim-airline ,vimPlugins.vim-fugitive ,vimPlugins.vim-polyglot ,vimPlugins.vim-rhubarb ,vimPlugins.youcompleteme)
  - vimPlugins.ale (vimPlugins.denite-nvim ,vimPlugins.The_NERD_tree ,vimPlugins.vim-airline ,vimPlugins.vim-fugitive ,vimPlugins.vim-polyglot ,vimPlugins.vim-rhubarb ,vimPlugins.youcompleteme)
  - vimPlugins.denite (vimPlugins.denite-nvim ,vimPlugins.The_NERD_tree ,vimPlugins.vim-airline ,vimPlugins.vim-fugitive ,vimPlugins.vim-polyglot ,vimPlugins.vim-rhubarb ,vimPlugins.youcompleteme)
  - vimPlugins.fugitive (vimPlugins.denite-nvim ,vimPlugins.The_NERD_tree ,vimPlugins.vim-airline ,vimPlugins.vim-fugitive ,vimPlugins.vim-polyglot ,vimPlugins.vim-rhubarb ,vimPlugins.youcompleteme)
  - vimPlugins.polyglot (vimPlugins.denite-nvim ,vimPlugins.The_NERD_tree ,vimPlugins.vim-airline ,vimPlugins.vim-fugitive ,vimPlugins.vim-polyglot ,vimPlugins.vim-rhubarb ,vimPlugins.youcompleteme)
  - vimPlugins.rhubarb (vimPlugins.denite-nvim ,vimPlugins.The_NERD_tree ,vimPlugins.vim-airline ,vimPlugins.vim-fugitive ,vimPlugins.vim-polyglot ,vimPlugins.vim-rhubarb ,vimPlugins.youcompleteme)
  - vimPlugins.targets-vim (vimPlugins.denite-nvim ,vimPlugins.The_NERD_tree ,vimPlugins.vim-airline ,vimPlugins.vim-fugitive ,vimPlugins.vim-polyglot ,vimPlugins.vim-rhubarb ,vimPlugins.youcompleteme)
  - vimPlugins.vim-go (vimPlugins.denite-nvim ,vimPlugins.The_NERD_tree ,vimPlugins.vim-airline ,vimPlugins.vim-fugitive ,vimPlugins.vim-polyglot ,vimPlugins.vim-rhubarb ,vimPlugins.youcompleteme)
  - vimPlugins.vim-grepper (vimPlugins.denite-nvim ,vimPlugins.The_NERD_tree ,vimPlugins.vim-airline ,vimPlugins.vim-fugitive ,vimPlugins.vim-polyglot ,vimPlugins.vim-rhubarb ,vimPlugins.youcompleteme)
  - vimPlugins.vim-lsc (vimPlugins.denite-nvim ,vimPlugins.The_NERD_tree ,vimPlugins.vim-airline ,vimPlugins.vim-fugitive ,vimPlugins.vim-polyglot ,vimPlugins.vim-rhubarb ,vimPlugins.youcompleteme)
  - vimPlugins.vim-markdown (vimPlugins.denite-nvim ,vimPlugins.The_NERD_tree ,vimPlugins.vim-airline ,vimPlugins.vim-fugitive ,vimPlugins.vim-polyglot ,vimPlugins.vim-rhubarb ,vimPlugins.youcompleteme)
  - vimPlugins.vim-pandoc (vimPlugins.denite-nvim ,vimPlugins.The_NERD_tree ,vimPlugins.vim-airline ,vimPlugins.vim-fugitive ,vimPlugins.vim-polyglot ,vimPlugins.vim-rhubarb ,vimPlugins.youcompleteme)
  - vimPlugins.vim-puppet (vimPlugins.denite-nvim ,vimPlugins.The_NERD_tree ,vimPlugins.vim-airline ,vimPlugins.vim-fugitive ,vimPlugins.vim-polyglot ,vimPlugins.vim-rhubarb ,vimPlugins.youcompleteme)
  - vimPlugins.vim-visual-multi (vimPlugins.denite-nvim ,vimPlugins.The_NERD_tree ,vimPlugins.vim-airline ,vimPlugins.vim-fugitive ,vimPlugins.vim-polyglot ,vimPlugins.vim-rhubarb ,vimPlugins.youcompleteme)
</details>

```
which looks ok so I want to merge. @Mic92 I wonder about the `error: build log of '/nix/store/wk88ns0zsszylkknfvdv4amj3qnkrdck-vimplugin-vim-fugitive-2019-04-24.drv' is not available` line here. Should I care ?
```
$ git worktree add /home/teto/.cache/nix-review/pr-60202/nixpkgs ee48e784574a823cce58456301b29b988db71ce5
Préparation de l'arbre de travail (HEAD détachée ee48e784574)
Extraction des fichiers: 100% (18930/18930), fait.
HEAD est maintenant à ee48e784574 Merge pull request #60194 from xrelkd/update/tmux
$ nix-env -f /home/teto/.cache/nix-review/pr-60202/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 661384ec605a1bd9441b3242b157d8dc7eb4de1b
La fusion automatique a réussi ; stoppée avant la validation comme demandé
$ nix-env -f /home/teto/.cache/nix-review/pr-60202/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/teto/.cache/nix-review/pr-60202/build.nix
[31 built, 32 copied (1482.3 MiB), 290.9 MiB DL]
https://github.com/NixOS/nixpkgs/pull/60202
16 package were build:
vimPlugins.nerdtree vimPlugins.YouCompleteMe vimPlugins.airline vimPlugins.ale vimPlugins.denite vimPlugins.fugitive vimPlugins.polyglot vimPlugins.rhubarb vimPlugins.targets-vim vimPlugins.vim-go vimPlugins.vim-grepper vimPlugins.vim-lsc vimPlugins.vim-markdown vimPlugins.vim-pandoc vimPlugins.vim-puppet vimPlugins.vim-visual-multi

[0.0 MiB DL]
error: build log of '/nix/store/wk88ns0zsszylkknfvdv4amj3qnkrdck-vimplugin-vim-fugitive-2019-04-24.drv' is not available
$ nix-shell /home/teto/.cache/nix-review/pr-60202/shell.nix

```
