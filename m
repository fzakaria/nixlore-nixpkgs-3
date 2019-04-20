From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.libapreq2: install the perl & apache modules (19.03 backport)
Date: Sat, 20 Apr 2019 01:09:05 +0000
Message-ID: <59910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59910
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2f25d58fc8d6e0edaceb6767efc588b4e0280b3d)

###### Motivation for this change
19.03 backport of https://github.com/NixOS/nixpkgs/pull/59861 because `libapreq2` is missing required functionality and is almost useless as is. This is safe for a backport because it doesn't modify touch any existing functionality, only adds missing (expected) features.

ping @xeji as you seem to be keen on merging perl related PRs :smile:
NOTE: @volth has given me the ["LGTM"](https://github.com/NixOS/nixpkgs/issues/59773#issuecomment-484736667) on this change.

###### Things done
See https://github.com/NixOS/nixpkgs/pull/59861 for details.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59910
base-commit: 2cef8127e04d1de7af0b4579defe40b632be39a7
