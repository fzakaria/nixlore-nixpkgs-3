From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] elmPackages.{elm-test,elm-analyse..}: tooling additions and fixes
Date: Sun, 09 Jun 2019 14:29:29 +0000
Message-ID: <62899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62899
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## tl;dr
This adds missing and fixes some existing tooling for elm-lang ecosystem

## Motivation
- `nodePackages.elm-test` is broken
- many commonly used tools are missing
- many tools fail to install via npm due to the binwrap issue.

This PR is based on [nix-elm-tools](https://github.com/turboMaCk/nix-elm-tools)

**detailed info can be found in commit message**

few additions remarks which can become dated:

- elmi-to-json is compiled from source using cabal2nix similar to elm-format
- there is one patch included - PR is opened in upstream package https://github.com/stoeffel/elmi-to-json/pull/28

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md). **[I hope]**

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62899
base-commit: 2c96ca1c83a31773b02d98ec26b02285220309ed
