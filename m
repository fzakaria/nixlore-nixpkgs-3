From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mycli: 1.19.0 -> 1.20.1
Date: Wed, 09 Oct 2019 07:04:38 +0000
Message-ID: <70834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70834
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The package did not build anymore:
```
Requirement already satisfied: configobj>=5.0.5 in /nix/store/j85bgcwp8kgbn7pjz9h5iycvslq42djj-python3.7-configobj-5.0.6/lib/python3.7/site-packages (from mycli==1.19.0) (5.0.6)
Requirement already satisfied: PyMySQL>=0.9.2 in /nix/store/vrgqwdq8w17n7d6l3acmni67zryygnlk-python3.7-PyMySQL-0.9.3/lib/python3.7/site-packages (from mycli==1.19.0) (0.9.3)
Requirement already satisfied: Pygments>=1.6 in /nix/store/v7n8sbpknx2s8yxl3a2dxjzpw15px03q-python3.7-Pygments-2.4.2/lib/python3.7/site-packages (from mycli==1.19.0) (2.4.2)
Requirement already satisfied: cli-helpers[styles]>=1.0.1 in /nix/store/31gqi05ljs0k9f2dkq6y7vdrwh7gvr1g-python3.7-cli_helpers-1.2.1/lib/python3.7/site-packages (from mycli==1.19.0) (1.2.1)
Collecting sqlparse<0.3.0,>=0.2.2 (from mycli==1.19.0)
  ERROR: Could not find a version that satisfies the requirement sqlparse<0.3.0,>=0.2.2 (from mycli==1.19.0) (from versions: none)
ERROR: No matching distribution found for sqlparse<0.3.0,>=0.2.2 (from mycli==1.19.0)
builder for '/nix/store/636a8bjb1kfyshrdvrd36d5r17nn0w7b-mycli-1.19.0.drv' failed with exit code 1
error: build of '/nix/store/636a8bjb1kfyshrdvrd36d5r17nn0w7b-mycli-1.19.0.drv' failed
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70834
base-commit: d8218de5c53c5b1984d27f37182ced01a88808b0
