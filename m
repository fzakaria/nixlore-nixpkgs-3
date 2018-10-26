From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] strongswan-swanctl: adapt options to strongswan-5.7.1
Date: Fri, 26 Oct 2018 22:01:17 +0000
Message-ID: <49197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49197
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The options of the strongswan-swanctl module need to be adapted from strongswan-5.6.3 to the current version of strongswan-5.7.1.

###### Things done

The changes were found by executing the following in the strongswan
repo (https://github.com/strongswan/strongswan):
```
git diff 5.6.3..5.7.1 src/swanctl/swanctl.opt
```
The manual also builds correctly with these changes.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

@GrahamcOfBorg test strongswan-swanctl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49197
base-commit: 6e621a0fea72987206a9211bbe66e45184ec2754
