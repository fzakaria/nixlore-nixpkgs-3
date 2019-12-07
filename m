From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [19.09] thunderbird, thunderbird-bin: 68.2.2 -> 68.3.0
Date: Sat, 07 Dec 2019 00:14:20 +0000
Message-ID: <75126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75126
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

Backport of #74973

Thunderbird 68.3 [comes with fixes for several security vulnerabilities](https://www.mozilla.org/en-US/security/advisories/mfsa2019-38/), some of them with "high" impact according to Mozilla.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`):
  * `/nix/store/y48mj45c834k64hih929p629gfr2840h-thunderbird-68.3.0/bin/thunderbird`
  * `/nix/store/nslx1b6by3gmplp4gx0hlk2y0g6hdzzm-thunderbird-bin-68.3.0/bin/thunderbird`
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @nbp, @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75126
base-commit: 131ff6dd9c8dc64dc7e0c4ece49782dbf54bff83
