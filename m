From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ns-2: init at 2.35
Date: Sat, 29 Sep 2018 13:27:02 +0000
Message-ID: <47524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47524
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[NS2](https://www.isi.edu/nsnam/ns/) is a previous incarnation of the [NS3](https://www.nsnam.org/) network simulator that is [already in nixpkgs][ns3-nix]. NS3 is a next-to-complete rewrite of NS2, and while it is considered superior, feature parity is yet to achieve. For that reason, NS2 is still actively used in the research community.

I haven't placed NS2 next to NS3 in `development/libraries/...` since NS2 is mainly used through the `ns` executable, as opposed to NS3 that is primarily a set of libraries to link against.

[ns3-nix]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/science/networking/ns3/default.nix
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47524
base-commit: dabdd7b329596e4cf77eaec88352a41dedb73208
