From: "concatime" <concatime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Updating dependencies of neovim
Date: Mon, 30 Apr 2018 00:51:36 +0000
Message-ID: <39696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39696
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pythonPackages.neovim: 0.2.4 -> ~~0.2.5~~ 0.2.6
gem-neovim: 0.6.2 -> 0.7.0
gem-msgpack: 1.2.2 -> 1.2.4

###### Motivation for this change
In neovim, `:CheckHealth`:
```
WARNING: Latest nvim-python-neovim is NOT installed: 0.2.6
WARNING: Gem "neovim" is out-of-date. Installed: 0.6.2, latest: 0.7.0
```

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39696
base-commit: c2769395b35ea3c6b6de157a9ed66ed4a74e42d0
