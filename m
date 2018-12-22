From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.cli-helpers: fix missing dependencies
Date: Sat, 22 Dec 2018 17:17:32 +0000
Message-ID: <52692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52692
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I tried to update pgcli and noticed that cli-helpers were not being built, e.g.
```
Collecting configobj>=5.0.5 (from cli-helpers==1.1.0)
  Could not find a version that satisfies the requirement configobj>=5.0.5 (from cli-helpers==1.1.0) (from versions: )
No matching distribution found for configobj>=5.0.5 (from cli-helpers==1.1.0)
builder for '/nix/store/85x4157vczhfkfi1dcsvka68zkhsi9cw-python3.7-cli_helpers-1.1.0.drv' failed with exit code 1
```
This commit introduces two new dependencies for this package, configobj and mock. I have tested the modified package against pgcli.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52692
base-commit: bacc8e6a545780fde4da2126a530c610ba379f7c
