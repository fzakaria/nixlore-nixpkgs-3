From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildGoModule: do not strip modSha256 from derivation
Date: Sat, 07 Mar 2020 22:37:39 +0000
Message-ID: <82027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82027
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally the only reason to strip an attr from a derivation is to prevent a
rebuild when the attr changes or hide a private implementation detail, but this
attribute is a meaningful part of the package, so causing a rebuild on it
changing is not an issue. Keeping it as part of the derivation allows us to
inspect the `modSha256` in tools like [nixpkgs-update](https://github.com/ryantm/nixpkgs-update).

Specifically, this allows us to run a cmd like `nix eval -f . pkgs.tflint.drvAttrs.modSha256`
to get the current value, which is how the bot finds it to replace with the new
version in the Rust ecosystem.

###### Motivation for this change

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82027
base-commit: 4df960191e5e11d8f3f246775a3b6771613bbd7f
