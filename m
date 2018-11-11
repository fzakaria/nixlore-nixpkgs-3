From: "tathougies" <tathougies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Enable musl support for ebtables
Date: Sun, 11 Nov 2018 18:23:14 +0000
Message-ID: <50242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50242
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

By default, `ebtables` depends on shared object initialization routines which are not supported in the musl dynamic linker. `ebtables` can also be built statically, and then works fine with musl. This patch adds an option to enable static builds for `ebtables`, and enables this by default for musl.

Additionally, there is some name-shadowing going on with the `ethhdr` struct. I used the C preprocessor to get rid of this, but I'm open to suggestions on how to make this better.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50242
base-commit: 1de9c8a023a4000e250e07f18d42b900c6db6cf8
