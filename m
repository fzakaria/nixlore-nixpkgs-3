From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] programs/bash: install nix-bash-completions if completion is enabled
Date: Wed, 28 Feb 2018 18:33:48 +0000
Message-ID: <36136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36136
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Enable completion for the Nix command line tools when bash completion is enabled.

The completion scripts should be pretty solid now, and I think it would be good for the user experience to install it automatically when the user have toggled `programs.bash.enableCompletion`.

###### Things done

Removed spotty nixops completion, which wasn't ready for prime time, from nix-bash-completions.

Added a note to the 18.03 changelog.

Tested VMs with `nixos-rebuild build-vm` configured with `programs.bash.enableCompletion` turned on and off.

cc @bjornfor

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36136
base-commit: f1dd205c4e5ac28931ae8cdcde9d3c9a8ed2a0f5
