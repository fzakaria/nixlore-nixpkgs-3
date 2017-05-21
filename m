From: "ivantomac" <ivantomac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Customizing vim breaks gvim and xxd symlinks
Date: Sun, 21 May 2017 14:17:33 +0000
Message-ID: <25970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25970
X-GitHub-Login: ivantomac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Having `vim_configurable` in `environment.systemPackages` correctly exposes `gvim` and `xxd`.
Overriding settings using `vim_configurable.customize { ... }` as described in `pkgs/misc/vim-plugins/vim-utils.nix` hides `gvim` and `xxd`.

On IRC it has been suggested to add `vimHugeX`, which is in `pkgs/top-level/all-packages.nix` defined as `vimHugeX = vim_configurable`, as a low priority package to work around this issue and while this did expose `gvim`, it didn't use any of the settings overrides.

My current workaround for `gvim` is to add `gvim = "vim -g"` to `programs.bash.shellAliases`.

### Steps to reproduce

Add `vim_configurable.customize { ... }` to `environment.systemPackages` and run `nixos-rebuild switch`.
`gvim` and `xxd` are not in the path.

Replace the above expression with just `vim_configurable` and `gvim` and `xxd` work correctly.

## Technical details

* System: (NixOS: `17.03.1160.f2c4af4e3b (Gorilla)`)
* Nix version: (`nix-env (Nix) 1.11.8`)
* Nixpkgs version: (`17.03.1160.f2c4af4e3b`)
* Sandboxing enabled: (`build-use-sandbox = true`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25970
