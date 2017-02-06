From: "andsild" <andsild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vint: init at 0.3.11
Date: Mon, 06 Feb 2017 15:16:17 +0000
Message-ID: <22497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22497
X-GitHub-Login: andsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
New package

I tested using python35 and python36: `nix-env -f $NIXPKGS --option build-use-chroot true --option use-binary-caches false -i vim-vint`, `nix-shell -I nixpkgs=. --pure -p vim-vint`, and `nix-build -A vim-vint && ./result/bin/vint`

I made sure that the resulting executable worked on vimrc-files, e.g. `vint ~/.vimrc --color`
###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22497
base-commit: 2d05ac72d51aa02341ea251f3dbed3772f07a159
