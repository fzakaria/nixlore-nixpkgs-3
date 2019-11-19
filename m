From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/prometheus: 'configText' -> 'configFile' and final config in /etc
Date: Tue, 19 Nov 2019 12:11:37 +0000
Message-ID: <73751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73751
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
This allows for configuration of a custom path to the main Prometheus config file. At the same time `configText` becomes obsolete, as `configFile` is easily combined with `pkgs.writeText` for users of the module.

Most importantly though, this PR symlinks `/etc/prometheus/prometheus.yaml` to the promtool checked configuration. Which, is desirable for optional user application of `reloadIfChanged = true` on the Prometheus systemd service. By referencing a store path only, it is currently not possible to SIGHUP Prometheus when the configuration changes.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @WilliButz @globin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73751
base-commit: ff1ead8d4241f788e65ff3594ae620f7e60f59f5
