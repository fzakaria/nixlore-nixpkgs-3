From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/deluge: fix directory creation errors
Date: Sun, 01 Sep 2019 14:35:58 +0000
Message-ID: <67888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67888
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Directory creation errors exist in the `deluge` module currently because of the `systemd` `tmpfiles.d` rules.

Summary of the problem:
- the module creates `cfg.dataDir` to be owned by `cfg.user`
- the module then attempts to create `${cfg.dataDir}/.config/deluge` to be owned by `cfg.user`
- `tmpfiles.d` notices that `${cfg.dataDir}/.config` doesn't exist exist but is required... with no rule specified `tmpfiles.d` is forced to create the directory with `root` ownership (the default)
- `tmpfiles.d` then attempts to create `${cfg.dataDir}/.config/deluge` to be owned by `cfg.user` which is considered unsafe because... `tmpfiles.d` won't create ownership hierarchies like this

People who wish to utilize `tmpfiles.d` need to keep this in mind.

NOTE: This PR is meant as a replacement for #67852.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @gleber @bricewge

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67888
base-commit: 09340647918b70bda1b5168664ec405f2b7634a4
