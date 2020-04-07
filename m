From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd-nspawn: reload or restart machines on config change
Date: Tue, 07 Apr 2020 13:58:34 +0000
Message-ID: <84608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84608
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I started working on a draft for improved nixos-containers (using
`networkd` and `.nspawn` units) after the networkd hackathon[1] which
isn't published yet.

Quite recently I realized that when changing a `.nspawn`-unit, the
`switch-to-configuration.pl` doesn't activate those changes. This patch
takes care of it with the following changes:

* It's possible to declare whether to restart or reload such a unit. The
  restart option is the default. In that case the
  `systemd-nspawn@<machine-name>.service`[2]-unit will be restarted or reloaded.

* By default, all `.nspawn`-units are part of the `machines.target`.

* A VM-test covers all those cases including a custom reload-script to
  activate a new configuration in the machine.

* I had to remove the `--keep-unit` flag on startup to fix the restart
  of the unit. This is a known issue[3].

It's also possible to use a reload to activate a new configuration
inside a nspawn-machine with a config like this:
``` nix
{ pkgs, ... }: {
  systemd.nspawn.test-container.reloadOnChange = true;
  systemd.nspawn.test-container.restartOnChange = false;
  systemd.services."systemd-nspawn@test-container".serviceConfig.ExecReload = "${pkgs.writeScriptBin "activate" ''
    #! ${pkgs.runtimeShell} -xe
    systemd-run --machine test-container --pty --quiet -- /bin/sh --login -c \
      '${containerCfg}/bin/switch-to-configuration test'
  ''}/bin/activate";
}
```
[1] https://discourse.nixos.org/t/networkd-sprint-2019-11-23-24-in-munich/4578
[2] https://github.com/systemd/systemd/blob/v243/units/systemd-nspawn@.service.in
[3] https://github.com/NixOS/nixpkgs/pull/80169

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
GitHub: https://github.com/NixOS/nixpkgs/pull/84608
base-commit: d7b98129fea1ed08a645096b16c424e3cabf77e5
