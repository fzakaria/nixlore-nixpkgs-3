From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix hostapd's place in systemd dependency tree.
Date: Wed, 22 Aug 2018 11:23:06 +0000
Message-ID: <45464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45464
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after clause:
* Remove unrelated services. They don't need to be there for a link-level service
* Only retain sys-subsystem-net-devices-${if}.device as this is only what hostapd needs

requiredBy clause:
* Add hostapd as a requirement for the ${if} link to be brought up.

wantedBy clause:
* Remove general network.target, as this is already implied from dependencies
stacked above hostapd. And if it's not implied than starting hostapd is not required
for this particular network configuration.

###### Motivation for this change
bridge setup races with hostapd, and if it wins, the bridge fails to start, see:  https://github.com/NixOS/nixpkgs/issues/16090

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45464
base-commit: 29d0eec15faa315b45bbae08f43ac40e7cb2b4aa
