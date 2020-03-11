From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/systemd: apply .link even when networkd is disabled
Date: Wed, 11 Mar 2020 09:28:56 +0000
Message-ID: <82310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82310
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The `systemd.network.links` option is now respected even when systemd-networkd is disabled.
This mirrors the behaviour of systemd - It's udev that parses `.link` files,
not systemd-networkd.

I added a test that creates a dummy interface and checks for the MTU to be set according to the `.link` file.

Follow-up of https://github.com/NixOS/nixpkgs/pull/77405#issuecomment-597357774

Thanks to @NinjaTrappeur for helping me unclutter some of the module code and being ~~a rubberduck~~ infinite recursion slayer / father of the dragon and liberator of slaves.

cc @obadz @danielfullmer

Should probably be backported to 20.03, given we don't default to networkd, meaning `.link` file handling is broken there.

@GrahamcOfBorg build nixosTests.networking.networkd.link nixosTests.networking.scripted.link

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82310
base-commit: b155a62dadb04d41cc8443d189d9168ccaba30af
