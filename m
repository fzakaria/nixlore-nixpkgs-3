From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rubyWithPackages.libv8: fix compilation
Date: Tue, 18 Feb 2020 21:33:02 +0000
Message-ID: <80470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80470
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This works around the removed option to build with a system libv8 that happened in https://github.com/rubyjs/libv8/commit/c714ddf12c4c16f5a66814f12e1ecc81d9c3cf3a#diff-e4644139217623558c4f0b5fd4e07805 and uses the still existing code to simply hardcode the option for now.

This should be good enough for 20.03 but we'll probably have to find a more future-proof way to do this later.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

ZHF: #80379
rubyPackages: update #76595

@alyssais @zimbatm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80470
base-commit: 1b96f9b68c728985bb94bb19c095330538827138
