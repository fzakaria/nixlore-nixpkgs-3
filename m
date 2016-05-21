From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] neovim: fix Man command
Date: Sat, 21 May 2016 04:23:55 +0000
Message-ID: <15590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15590
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

`/usr/bin/man` is used in two places in [the targeted file](https://github.com/neovim/neovim/blob/9d3449852bd35c9283948186d0259c1bf73b8579/runtime/autoload/man.vim).  All the files in the `runtime` directory seem to be copied to `~/.config/nvim` on installation, so I thought changing them in preInstall was the right move, but if I'm mistaken on that or anything else, I'd be happy to fix it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15590
base-commit: a37e639cecbe9c8b915a1b509ab4901079351296
