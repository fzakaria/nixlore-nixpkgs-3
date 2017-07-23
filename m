From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh auto-completion for packages in environment not working
Date: Sun, 23 Jul 2017 16:16:59 +0000
Message-ID: <27587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27587
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

zsh cannot find completion files for installed packages. This fails because when `programs.zsh.enableCompletion` is set, `autoload -U compinit && compinit` is run before
```
for p in ''${(z)NIX_PROFILES}; do
   fpath+=($p/share/zsh/site-functions $p/share/zsh/$ZSH_VERSION/functions $p/share/zsh/vendor-completions)
done
```
### Steps to reproduce
```
environment.systemPackages = [ pass ];
programs.zsh.enableCompletion = true;
```
trying to run `pass <tab>` yields the directories but should show the current entries in pass instead.
running `autoload -U compinit && compinit` in the interactive shell enables completion again.
There is also no declarative way to have autoload -U compinit run below the inclusion of the installed completions.

## Technical details

* System: 17.09.git.74b40c3
* Nix version: 1.11.11
* Nixpkgs version: 17.09.git.74b40c3bd3
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27587
