From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] newsboat: 2.18 -> 2.19
Date: Mon, 23 Mar 2020 08:20:33 +0000
Message-ID: <83190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83190
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/newsboat/newsboat/releases/tag/r2.19

###### Things done

- [x] Switched to asciidoctor - removed some not needed now deps.
- [x] Quote homepage URL.
- [x] Switched to `preCheck` from `checkPhase` so rust tests will run as well.
- [x] Removed unneeded `NIX_CFLAGS` for NixOS / Linux
- [ ] Checked that Darwin only NIX_CFLAGS are still needed.

Please see TODO in code.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @dotlambda , @nicknovitski .

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83190
base-commit: db4ccddb35dc35d7014a8dafa6b82530ad9a4374
