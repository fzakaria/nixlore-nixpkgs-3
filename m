From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oh-my-zsh: Fix oh-my-zsh's loading of ~/.oh-my-zsh
Date: Fri, 07 Oct 2016 21:28:26 +0000
Message-ID: <19342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19342
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Before the patch would cause share/oh-my-zsh/templates/zshrc.zsh-template to start with:

```
# If you come from bash you might have to change your $PATH.
ZSH=/nix/store/2r5rclvhqzzn32jp8d5ia630ydp3fzlf-oh-my-zsh-git-2016-09-24/share/oh-my-zsh/

# Path to your oh-my-zsh installation.
export ZSH=$HOME/.oh-my-zsh
```

Now it starts with:

```
# Path to your oh-my-zsh installation.
export ZSH=/nix/store/s5kbzx7mcpphm43kjvg6kdh49nfmdx9w-oh-my-zsh-git-2016-08-01/share/oh-my-zsh
```
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19342
base-commit: 435673b9488e1250fcc0608c9a2ba3f7616ff4c6
