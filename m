From: "samdoshi" <samdoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromaprint: 1.3.2 -> 1.4.3
Date: Wed, 09 Oct 2019 10:23:10 +0000
Message-ID: <70848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70848
X-GitHub-Login: samdoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Upgrade `chromaprint` 1.3.2 to 1.4.3. This fixes an issue with Picard and `fpcalc`, though Picard itself has an annoying habit of saving the absolute path to `fpcalc` (i.e. in the store) in the user configuration, and thus updates to `fpcalc` are not picked up automatically. I'm planning on submitting a patch to remove that behaviour from Picard.

`nix-review` wanted to build _a lot_... so I've left it running for a bit...

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @ehmry

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70848
base-commit: f251c29484e6a6a3e493b72b7179bddfb8a2a618
