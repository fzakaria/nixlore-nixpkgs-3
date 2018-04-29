From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/keepalived: Implemented vrrp-instance track scripts and track interfaces
Date: Sun, 29 Apr 2018 10:41:27 +0000
Message-ID: <39671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39671
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It would be nice to be able to explicitly declare keepalived virtual IP healthcheck scripts and interfaces, in order for failover to make sense.

Furthermore; tracking scripts in particular, cannot be included with `keepalived.extraConfig`, because VRRP scripts must be declared **above** script usage in keepalived.conf , otherwise keepalived will complain with something like:
> Keepalived_vrrp[4265]: check_script no match, ignoring...

See: http://www.askmrisp.com/2017/04/17/solved-keepalived-not-running-track_script/ for details.


###### Things done

- [X] Tested full backward-compatibility in that keepalived.conf is **not** changed if no track scripts or track interfaces are added to the config, and that **all** new top-level options have default values.
- [X] Tested track scripts and track interfaces on NixOS 17.09 + 18.03, both with keepalived v1.3.6
- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions - **Ubuntu 17.10**
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39671
base-commit: 4dc33d06b98a2851694f7e903779a240f5f20837
