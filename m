From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode-extensions.ms-vscode-remote.remote-ssh: init at 0.48.0
Date: Mon, 23 Dec 2019 02:33:52 +0000
Message-ID: <76202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76202
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Currently, using VSCode extension remote-ssh with NixOS host requires an [annoying patch](https://github.com/microsoft/vscode-remote-release/issues/648#issuecomment-503148523). This client-side patch changes the package so the host node (as found by `which node`)  is *always* used.

Main limitation: prior to patch, you could remote-ssh to Ubuntu without `nodejs_12` installed, and it would work by locally installing node binary. With this patch, you'll need to first `sudo apt install nodejs` or install nodejs in userspace via another means.

Benefit: as long as a NixOS box has `nodejs-12_x` installed, it now works out-of-the-box with `remote-ssh`. As does any other old OS, so this effectively fixes https://github.com/microsoft/vscode-remote-release/issues/103.

Closes https://github.com/rycee/home-manager/issues/939

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers
Not maintainers, but following people may have input:
cc @simonchatts @luxferresum @aanderse @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76202
base-commit: 87979bb0a364073dbde058c6f14216b8abf7c84e
