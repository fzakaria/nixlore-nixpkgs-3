From: "lucafavatella" <lucafavatella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] androidenv: enhance script for the generated expressions
Date: Sun, 08 Mar 2020 17:42:32 +0000
Message-ID: <82067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82067
X-GitHub-Login: lucafavatella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make the generation of androidenv generated expressions more reproducible.

This started by extracting the non-controversial bits from PR #58131 , that almost got approval in Apr 2019 but was not merged for [the presence of bits requiring further refinement](https://github.com/NixOS/nixpkgs/pull/58131#issuecomment-487743116).

(I was considering to propose an unrelated androidenv PR and I read in the PR template re helping reviewing PRs, so I am triaging androidenv-related PRs and trying to bring them forward.)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
  - **Not applicable**.
- Built on platform(s) - **Not applicable in itself**, tested via #82118 so please refer to that.
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) - **Not applicable**
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` - **Not applicable**
- [ ] Tested execution of all binary files (usually in `./result/bin/`) - **Not applicable**
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after) - **Not applicable**
- [x] Ensured that relevant documentation is up to date
  - [x] doc/languages-frameworks/android.section.md#updating-the-generated-expressions
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82067
base-commit: 3f22f3a044c4e4d86d28b00d8fb26e9138db6576
