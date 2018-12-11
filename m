From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xpra: 2.3.4 -> 2.4.2
Date: Tue, 11 Dec 2018 18:56:01 +0000
Message-ID: <51877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51877
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

XPRA is broken as of now (https://github.com/NixOS/nixpkgs/issues/41106 and https://github.com/NixOS/nixpkgs/issues/30822), here's hoping the bump fixes it.

There was another curious artifact in 2.3.4, by the way -- the features file had this:
```
$ ag LOCAL_SERVERS_SUPPORTED /nix/store/kfrnj33702mfa8y8629adh894ccn731z-xpra-2.3.4/lib/python3.6/site-packages/xpra/
/nix/store/kfrnj33702mfa8y8629adh894ccn731z-xpra-2.3.4/lib/python3.6/site-packages/xpra/platform/features.py
14:LOCAL_SERVERS_SUPPORTED = PYTHON2
```
..which resulted in `xpra` having no `start` subcommand.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51877
base-commit: ebd47d7b542d05fd3f3992065e8327aa29094dda
