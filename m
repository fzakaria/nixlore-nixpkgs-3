From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Backport "Remove default value for nixpkgs.system" to release-19.03
Date: Wed, 07 Aug 2019 13:35:20 +0000
Message-ID: <66273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66273
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra, @samueldr, @sphalerite this backports https://github.com/NixOS/nixpkgs/commit/7eb332af5d6e4ed76030f84d68bb62eaca7fdac2 to `release-19.03`.

Without this, building a custom installation ISO image on MacOS results in a different derivation than when it's build on my Linux-based Hydra. Even when I set the `system` parameter of `<nixpkgs>` to "x86_64-linux".

This is happening because the `nixpkgs.system` NixOS option has the default `builtins.currentSystem` which means that the generated manual has the string "x86_64-darwin" on my system but "x86_64-linux" on Hydra.

This prevents getting the image from my nix cache.

Backporting this should be save because `nixpkgs.system` is [set to a default anyway in `/nixos/lib/eval-config.nix`](https://github.com/basvandijk/nixpkgs/blob/7c375966f0d7d6db2ae05039fc4ff960d831bc17/nixos/lib/eval-config.nix#L43).

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66273
base-commit: 47f648c38ac9216c5bdef5156ccfdff8394daa6b
