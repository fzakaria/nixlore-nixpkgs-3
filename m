From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh-completion
Date: Tue, 27 Dec 2016 18:27:28 +0000
Message-ID: <21443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21443
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
While using `oh-my-zsh`, after installing `zsh-completions` I have got:
```
λ ~ → ag --all 
_store_cache:46: read-only file system: /nix/store/dz2ly4dhxn2s0whmjj1z9dhpbivadb6g-oh-my-zsh-git-2016-08-01/share/oh-my-zsh//cache//_AG_OPTS
```

### Steps to reproduce
* install `oh-my-zsh` together with `zsh-completions`
* open a terminal and try: `ag --all` + TAB

As a note, the completion does work, pressing `TAB` again does give:
```
λ ~ → ag --all-t
--all-text   -- search all text files, excluding hidden ones
--all-types  -- search all text files, excluding hidden ones and not obeying ignore files (.agignore, .gitignore...)
```

## Technical details

* System: nixos
* Nix version: (run `nix-env --version`): nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.1368.435b5f8
* both `oh-my-zsh` and `zsh-completions` comes from nixpkgs
* zshrc config:
```
λ ~ → cat .zshrc 
ZSH_CUSTOM=$HOME/.zsh_custom
ZSH_THEME="lambda-mod"

plugins=()

source $ZSH/oh-my-zsh.sh
source $(autojump-share)/autojump.zsh
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21443
