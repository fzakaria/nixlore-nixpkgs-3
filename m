From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Improve parallels-tools
Date: Sat, 20 Jan 2018 06:02:15 +0000
Message-ID: <34070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34070
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This PR adds new options controlling the parallels-tools module:
```nix
hardware.parallels.{
  autoMountShares = true;
  # not implemented yet
  package = pkgs.prl-tools.overrideAttrs( rec{ ... });
}
```
autoMountShares is helpful to disable when non-standard mount options are needed on shares.

###### Done:
* Fix prl-tools kernel issues on 18.03
* add `hardware.parallels.autoMountShares` option

###### Todo:
* add package override
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34070
base-commit: 76a01ad9d15e798fcf8e55adaa659c389a4c3fdf
