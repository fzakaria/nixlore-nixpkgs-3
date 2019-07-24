From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] wifi: Include CRDA regulatory database
Date: Wed, 24 Jul 2019 14:36:16 +0000
Message-ID: <65335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65335
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The WiFi regulatory database (CRDA) is a list, by country, of which frequencies are legal for use and how to use them. If it's missing, the kernel will use a global ruleset that might be just the intersection of what's legal in every country.

As many devices (e.g. phone hotspots) automatically apply the correct CRDA rules, it's possible for a hotspot to allocate a frequency band which is not globally legal. This is normally fine, as AP scans can be done passively and the beacons will include a country code for setting up CRDA on the client, but if the CRDA database is missing then the udev event will go unheeded.

In practice this means access points will either become impossible to connect to, or outright invisible. The problem is especially insidious because it's likely to occur during travel, when you may not have any other options for connecting to a network.

This commit enables CRDA if either wpa_supplicant or networkmanager is enabled, adding 264KiB to the closure size in either case.

There should be no documentation needed; it's entirely plug and play.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65335
base-commit: ed5143250008e58f03e25349234247ee15310ebb
