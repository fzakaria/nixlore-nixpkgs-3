From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] Rust Cross Compilation (1.32.0)
Date: Thu, 28 Feb 2019 19:40:22 +0000
Message-ID: <56540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56540
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is the same as #50866 but re-based and updated for Rust 1.32.0. It also does some other extra stuff like moving all output dirs to `target/{release, debug}` and being able to specify the build mode (`release` or `debug`).

the following derivations build:

- [x] `pkgs.pkgsCross.aarch64-multiplatform.rustc`
- [x] `pkgs.pkgsCross.aarch64-multiplatform.cargo`
- [x] `pkgs.pkgsCross.aarch64-multiplatform.fd`
- [x] `pkgs.pkgsCross.aarch64-multiplatform.synapse-bt`
- [x] `pkgs.pkgsCross.aarch64-multiplatform.webmetro`
- [x] `pkgs.pkgsCross.aarch64-multiplatform.miniserve`
- [x] `pkgs.pkgsCross.aarch64-multiplatform.ripgrep`
- [x] `pkgs.pkgsCross.aarch64-multiplatform.ethabi`
- [x] `pkgs.pkgsCross.aarch64-multiplatform.zola`
- [x] `pkgs.pkgsCross.aarch64-multiplatform.todiff`
- [x] `pkgs.pkgsCross.aarch64-multiplatform.gitAndTools.git-ignore`
- [x] `pkgs.pkgsCross.aarch64-multiplatform.gitAndTools.git-codeowners`
- [x] `pkgs.pkgsCross.aarch64-multiplatform.gitAndTools.git-absorb`
- [x] `pkgs.rustc`

I will attempt to updated this as soon as I figure out how to build more derivations. There are a lot more rust packages in nixpkgs, but these are likely a good starting point.

Any edits to or help with these derivations is appreciated.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56540
base-commit: 4ccb74011fc77cb761a3c33ed796724795425420
