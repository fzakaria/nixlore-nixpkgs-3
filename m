From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zerotierone: 1.2.12 -> 1.4.0
Date: Tue, 30 Jul 2019 17:29:12 +0000
Message-ID: <65605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65605
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation for this change
https://github.com/zerotier/ZeroTierOne/releases/tag/1.4.0
for release notes.

Removed the substitution in `osdep/LinuxEthernetTap.cpp` since it appears they now set the IP address programmatically instead of using `ip` to do it. The substitution in `osdep/ManagedRoute.cpp` still looks correct, though.

Tested and working fine on my ZT network.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @sjmackenzie @zimbatm @ehmry @obadz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65605
base-commit: 8760c695d4e1e98d53cdf410f0f509fa62f4fd41
