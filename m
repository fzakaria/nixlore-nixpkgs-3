From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] corerad: 0.1.8 -> 0.1.9
Date: Sun, 19 Jan 2020 16:30:42 +0000
Message-ID: <78034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78034
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

CoreRAD v0.1.9 introduces a small change to the config format that also necessitates a minor change to the NixOS module test. I wasn't sure if it was preferred to do the dependent change in the same PR, or in a different one. Let me know either way.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Both changes have been verified:
```
$ nix-build nixos/tests/corerad.nix
[...]
client: connected to guest root shell
client: (connecting took 0.00 seconds)
(0.17 seconds)
client: waiting for success: ping -c 1 fd00:dead:beef:dead::1
router # [   75.078734] corerad[741]: 2020/01/19 16:25:34 CoreRAD v0.1.9 (ALPHA) starting with configuration file "/nix/store/axjwfhk5iw9mk1dvrg87plivhb4kgrcd-corerad.toml"
router # [   75.167848] corerad[741]: 2020/01/19 16:25:34 eth1: "prefix": ::/64 [on-link, autonomous], preferred: 4h0m0s, valid: 24h0m0s
router # [   75.205786] corerad[741]: 2020/01/19 16:25:34 eth1: "lla": source link-layer address: 52:54:00:12:01:02
router # [   75.234719] corerad[741]: 2020/01/19 16:25:34 eth1: initialized, advertising from fe80::5054:ff:fe12:102
(11.57 seconds)
(91.23 seconds)
Verify SLAAC on client
client: waiting for success: rdisc6 -1 -r 10 eth1
(0.20 seconds)
client: waiting for success: ip -6 addr show dev eth1 | grep -q 'fd00:dead:beef:dead:'
(0.17 seconds)
client: must succeed: ip -6 addr show dev eth1
(0.04 seconds)
(0.41 seconds)
(92.72 seconds)
2 out of 2 tests succeeded
test script finished in 92.92s
cleaning up
killing client (pid 9)
killing router (pid 21)
(0.01 seconds)
/nix/store/raicncj37n0h2w28s4rpdng4if44bfgd-vm-test-run-unnamed
```
/cc @danderson

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78034
base-commit: b1f7e20ca834f4b1ebf0df0da0ad2698ec65635f
