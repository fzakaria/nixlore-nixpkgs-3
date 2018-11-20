From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] jupyter editor including extensions
Date: Tue, 20 Nov 2018 20:55:40 +0000
Message-ID: <50858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50858
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This WIP will be working on https://github.com/NixOS/nixpkgs/pull/49807 and valuable input from @MMesch. The idea is to bundle extend the `jupyter` editor with `extensions support. This requires several steps.

 - [X] include `extensions` (npm packages) and node packages (15 included for now)
 - [ ] link extensions with `jupyter labextension link <derivation>` and build with `webpack`.

Linking extensions allows for each npm package to be included separately. `--app-dir` and `JUPYTERLAB_DIR` control the directory that jupyterlab uses.

###### Motivation for this change

See https://github.com/NixOS/nixpkgs/pull/49807

###### Things done

See above.

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50858
base-commit: 36c6f8296eb4f4729da23a5ed359d99a6e058bf4
