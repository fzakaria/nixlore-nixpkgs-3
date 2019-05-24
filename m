From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim_configurable: build against gtk{2,3}-x11 instead of gtk{2,3} to fix builds on darwin
Date: Fri, 24 May 2019 18:01:55 +0000
Message-ID: <62018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62018
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`vim_configurable` fails to build on macOS. You can reproduce the failure by running `nix-build -A vim_configurable ~/.nix-defexpr/channels/nixpkgs/default.nix` when using the unstable channel.

This commit builds on the work by @smaret from https://github.com/NixOS/nixpkgs/pull/61912 and https://github.com/NixOS/nixpkgs/pull/61942 , by using `gtk{2,3}-x11` dependencies that override `cairo` to work on Darwin.

Related to https://github.com/NixOS/nixpkgs/issues/61891.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62018
base-commit: f631167557e812860f0c4079df85215703a461c8
