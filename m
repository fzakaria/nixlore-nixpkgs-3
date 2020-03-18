From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] syslinux: hardcode HEXDATE
Date: Wed, 18 Mar 2020 09:38:13 +0000
Message-ID: <82839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82839
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is one of many steps needed for syslinux reproducibility.

###### Motivation for this change

Improving reproducibility of syslinux. This doesn't make the package reproducible by itself, but is one of steps towards it. This working can be verified by opening `/nix/store/nahfzrphghj68g2dpik5w0zk9yxqar3i-syslinux-2019-02-07/share/syslinux/memdisk` in a hex editor - a constant string `"0x5e71e89e"` should be in it (a literal ASCII string).
```
000005b0: 4d45 4d44 4953 4b20 362e 3034 2030 7835  MEMDISK 6.04 0x5
000005c0: 6537 3165 3839 6500 ffff 0000 0000 0000  e71e89e.........
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82839
base-commit: 9b3515eb95d9b3bc033f43cd562fe2b14f9efd86
