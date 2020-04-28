From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: fix modules options types where the default is null
Date: Tue, 28 Apr 2020 17:39:00 +0000
Message-ID: <86236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86236
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They can be caught with `nixos-option -r` on an empty (`{...}:{}`) NixOS
configuration with warning like:
```
hardware.fancontrol.config = «error: The option value `hardware.fancontrol.config' in `/path/to/nixos/modules/services/hardware/fancontrol.nix' is not of type `strings concatenated with "\n"'.»;
```

They are actually the only kind of type error I get when using an empty configuration (not that bad!).

Obviously, most of the corrected options work well with `null` value, their implementation performs the check.
An indirect one is `hardware.parallels.package` which defaults to `config.boot.kernelPackages.prl-tools`. `prl-tools` is defined as `null` in `all-packages.nix` if kernel version is older than 4.15.

###### Motivation for this change

Correct options types, remove warnings.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86236
base-commit: 34444e7b454389924bfcb59708707504ced7ad0f
