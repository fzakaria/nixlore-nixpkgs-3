From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] diceware: add missing 'setuptools' to propagatedBuildInputs
Date: Thu, 10 Oct 2019 13:46:13 +0000
Message-ID: <70912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70912
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f641fca688c8be93bcb1c0f54920ce16e9b0e631)

###### Motivation for this change

Currently fails with:
```
[grahamc@Petunia:~]$ nix-shell -p diceware --run diceware
Traceback (most recent call last):
  File "/nix/store/izqgibxvwydd4yg29p2hym1zsfq4sxfy-diceware-0.9.6/bin/.diceware-wrapped", line 7, in <module>
    from diceware import main
  File "/nix/store/izqgibxvwydd4yg29p2hym1zsfq4sxfy-diceware-0.9.6/lib/python2.7/site-packages/diceware/__init__.py", line 19, in <module>
    import pkg_resources
ImportError: No module named pkg_resources
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70912
base-commit: 9bbad4c6254513fa62684da57886c4f988a92092
