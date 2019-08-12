From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchurl: Don't force-override curl's gssSupport to on unnecessarily
Date: Mon, 12 Aug 2019 04:45:50 +0000
Message-ID: <66506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66506
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* [x] Based on #66503, merge that first (simply because the changed lines are close together and may result in a conflict if done independently).

###### Motivation for this change

Bug #66499

The original intent in commit a1fec866 ```treewide: assemble all `fetchurlBoot` uses in overrides to `fetchurl` itself``` was to turn `gssSupport` *off* on Darwin, but the code actually also forced
it *on* on Linux.

This resulted in previous (e.g. overlays) `.override { gssSupport = false; }` being ignored (#66499).

This commit fixes it by just respecting the old value when it doesn't need to be forced to off.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @oxij @Infinisil @matthewbauer @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66506
base-commit: c78fead2069a6df49e18f0b4db4c833bba1b2902
