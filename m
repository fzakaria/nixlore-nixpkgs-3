From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zabbix: init at 4.4.0
Date: Sun, 20 Oct 2019 16:21:44 +0000
Message-ID: <71450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71450
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
With NixOS `19.09` we offer two LTS versions and 1 regular version of `zabbix`.

With the `19.09` release of NixOS I set the default version of `zabbix` to `4.2` which is not a LTS release. I *should* have selected `zabbix` `4.0` which *is* a LTS release. Unfortunately `4.2` is now end of life and users are urged to upgrade to `4.4`. See https://www.zabbix.com/life_cycle_and_release_policy for details.

To correct the problem I want to backport `zabbix` `4.4` to `19.09`, though not change the default as users should have explicitly choose to upgrade. Optionally, at the discretion of the release managers @disassembler and @lheckemann I could add some `warnings` to the `zabbix` modules instructing users to upgrade to a supported version.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @mmahut @PsyanticY

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71450
base-commit: 5e7a5c78c38e784a5bcbf5417c81414de3d987ab
