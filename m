From: "andyscott" <andyscott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] bazel: support tools/bazel workspace bootstrap scripts
Date: Mon, 05 Nov 2018 19:20:51 +0000
Message-ID: <49799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49799
X-GitHub-Login: andyscott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The standard (non-Nix) Bazel installations support a Bazel preloader file in `$WORKSPACE_ROOT/tools/bazel`. This file is required to build many Bazel projects (OSS and private), so this PR adds support by copying over the missing bootstrap script from the Bazel repo.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [x] ~Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49799
base-commit: d94d220b849e6df2eb9e22bd2ccf84109387592a
