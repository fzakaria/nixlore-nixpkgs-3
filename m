From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shorewall: fix RestartTriggers
Date: Wed, 04 Mar 2020 23:20:17 +0000
Message-ID: <81774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81774
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
My previous fix (now merged https://github.com/NixOS/nixpkgs/pull/80154) introduced a bug by removing `apply = lib.mapAttrs (name: text: pkgs.writeText "${name}" text);` causing `shorewall.service` to be corrupted, because `X-Restart-Triggers` is now set to a garbage value (the content of the files instead of their paths).
The service was still starting but many warnings of wrong syntax were emitted in its logs.

###### Things done
Fix `Restart-Triggers` in `shorewall` and `shorewall6` services by reverting `apply` and using `.source` instead of `.text`.
For config files, the more correct `types.lines` is also used instead of `types.str`.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81774
base-commit: ef34994d9a4407954c2207b3e72cb3a16fc9be56
