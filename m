From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] neovim: Allow overriding the derivation of neovim even through the c...
Date: Sun, 02 Jul 2017 17:50:19 +0000
Message-ID: <27056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27056
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…onfiguration wrapper

###### Motivation for this change
When using the neovim configuration options, the neovim derivation gets replaced by a wrapper that links to the actual neovim derivation output. In doing so, it hides the normal neovim derivation.
The problem is that if one wants to override an attribute of the underlying neovim (say, to patch it), using `overrideAttrs` will instead modify the wrapper, which is not the desired behavior.

This PR makes it so that calling `pkgs.neovim.overrideAttrs` always overrides the expected derivation, even when neovim gets configured before of after.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27056
base-commit: 79df6e80681ac4364d9dc7a6833ce8bbd93dd516
