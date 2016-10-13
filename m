From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [RFC][WIP] vim module: support pkg and vimrc specification
Date: Thu, 13 Oct 2016 01:14:28 +0000
Message-ID: <19502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19502
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Provide a way to select which vim derivation to use as the system-wide default editor (atm the package must contain `./bin/vim` - don't know if something like neovim (`./bin/nvim`), etc. should be supported as well - but since other options might also be incompatible `programs.neovim`, etc. would probably make more sense).

Add an option to define a default configuration which is written to `/etc/vim/vimrc` (doesn't make much sense atm since pkgs.vim doesn't parse this file (not yet, anyway)). However `vim_configurable` does source `/etc/vim/vimrc` (and `/etc/vimrc`) so that works :)
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Add an option for selecting which vim package to use and another one to
define a system wide vimrc (/etc/vim/vimrc - currently ignored).

TODO (WIP):
- [x] Probably add support for gvim (gvimrc) as well
- [ ] Use a modified `vimrc` for `pkgs.vim` that sources `/etc/vim/vimrc`? (we're currently using [The ArchLinux global vimrc](https://git.archlinux.org/svntogit/packages.git/plain/trunk/archlinux.vim?h=packages/vim?id=68f6d131750aa778807119e03eed70286a17b1cb))
- Use `/etc/vim/vimrc` or `/etc/vimrc`? (I personally prefer `/etc/vim/vimrc` since it keeps `/etc` cleaner if e.g. `gvimrc` is used as well)

cc @lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19502
base-commit: 1026bebee61a1664605cf58136164e47478bc2f3
