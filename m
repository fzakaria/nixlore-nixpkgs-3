From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Carnix: 0.8 -> 0.9
Date: Thu, 22 Nov 2018 18:33:26 +0000
Message-ID: <50923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50923
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Carnix 0.9 gives a way to merge the `crates-io.nix` from different packages into a single package, in two different ways:

- By producing a list of packages, and a way to recover `crates-io.nix` from that list, using `carnix generate-crates-io crates-io.list`.
- By introducing a new command, `carnix merge`, to merge the contents of multiple files (given on the standard input) into a single file.

It would be very cool to have just a crates-io.list, and generate `crates-io.nix` as a derivation. However:
- Carnix (required to produce `crates-io.nix`) still needs a `crates-io.nix` to be compiled.
- `carnix generate-crates-io` needs to download all the packages in the list. Can we let Hydra do that?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50923
base-commit: 6a2963f6813c2f1397b53a9aa45e0d92802f58d0
