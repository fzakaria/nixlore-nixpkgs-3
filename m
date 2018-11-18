From: "blaxill" <blaxill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/firewall: merge global and interface specific rules
Date: Sun, 18 Nov 2018 20:46:45 +0000
Message-ID: <50625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50625
X-GitHub-Login: blaxill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merge global and interface specific firewall.allowed* rules, instead of
silently dropping global rules when both types are set.

###### Motivation for this change

Currently global `networking.firewall.allowed*` are dropped for interfaces when they have interface specific rules. Although this was documented, the more intuitive option would be to merge the rules.

#47580

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))

   Ran `nix-build firewall.nix`, I'm not sure if it finished cleanly, it ends with:

~~~
syncing
walled: running command: sync
walled: exit status 0
attacker: running command: sync
attacker: exit status 0
test script finished in 22.48s
cleaning up
killing walled (pid 600)
killing attacker (pid 612)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/i6v45ivxy6r3w2hkhg4ifv8qcd5k4qxb-vm-test-run-firewall
~~~

- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50625
base-commit: 16626990d0846f8ed2400fd56a093371d38a7cd9
