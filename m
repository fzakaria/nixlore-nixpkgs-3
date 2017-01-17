From: "kjanosz" <kjanosz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oh-my-zsh: add share dir to pathsToLink
Date: Tue, 17 Jan 2017 20:59:48 +0000
Message-ID: <21957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21957
X-GitHub-Login: kjanosz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Some window/desktop managers do not add `share` directory or do it selectively.
Without it `oh-my-zsh` is not linked to `/run/current-system/sw/share`, which then makes it harder to set `$ZSH` variable in `.zshrc`

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21957
base-commit: 4e516363a87339681554c0bb1b6d9b54a7d6835e
