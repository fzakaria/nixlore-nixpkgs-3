From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bluez: add support for the sixaxis controller
Date: Wed, 12 Dec 2018 01:53:42 +0000
Message-ID: <51895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51895
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should add support for the Playstation Dualshock 3 and DualShock 4
controllers.

###### Motivation for this change

Currently the `bluez` package does not enable the `sixaxis` plugin.  This `sixaxis` plugin is needed to support the Playstation Dualshock 3 and DualShock 4 controllers.

This can be easily compiled with the following command if you have this branch checked out:
```sh
nix-build -E 'with import ./. { }; bluez.override { enableSixaxis = true; }'
```
It looks like `bluez` doesn't have any maintainers, and a lot of people have touched the `bluez` derivation, so I'm not sure who to ping about reviewing this.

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
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51895
base-commit: 22972fc875fca14208d3c087b73d06dd02c17527
