From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jazzy: 0.11.2 -> 0.12.0
Date: Tue, 12 Nov 2019 22:03:28 +0000
Message-ID: <73311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73311
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/realm/jazzy/releases/tag/v0.12.0

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Regarding the sandbox, I had to compile `jazzy.gems.ffi` and `jazzy.gems.sassc` without the sandbox due to https://github.com/NixOS/nixpkgs/issues/73310 and https://github.com/NixOS/nix/issues/3223, but that's a pre-existing issue (and only affects macOS 10.15). However the `jazzy` gem itself (and all other dependencies) compile under the sandbox (with the standard set of `extra-sandbox-paths` I use for Darwin due to Nix's darwin impurities).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73311
base-commit: 6236cffa69757549207ad7d2001d96ac16ad1cdf
