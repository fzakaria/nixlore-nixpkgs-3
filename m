From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/prometheus-*-exporters: minor fixes
Date: Fri, 06 Mar 2020 01:10:40 +0000
Message-ID: <81854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81854
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been playing with Prometheus and the NixOS modules are very nice! Run into a few problems in the exporters which this PR fixes:

* permitted values for logging options of SNMP exporter have changed in recent version (makes the NixOS test fail)
* `disableFileDelition` for mail exporter is misspelled and has no effect
* assertions that force user to either use `configuration` or `configFile` options do not work as intended, the assertion is triggered when user uses just `configFile` and doesn't touch `configuration`
* some shell arguments are not escaped so the command breaks for e.g. `unifiPassword` containing space (or filesystem path w/ space, eww)

###### Motivation for this change

NixOS prometheus experience only 98 % smooth.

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

cc @WilliButz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81854
base-commit: d472a3275236a4773f3ac87ac7ee088b6789668d
