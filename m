From: "edwintorok" <edwintorok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-19.03: fix hardened kernels
Date: Sun, 14 Apr 2019 11:00:53 +0000
Message-ID: <59461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59461
X-GitHub-Login: edwintorok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS 19.03 I get:
```
Error: modDirVersion 4.19.34 specified in the Nix expression is wrong, it should be: 4.19.34-hardened
```
Cherry-pick 922c07d2d2a857a5cf1685a2178dd3fd122f8b46 from master to fix it.

###### Motivation for this change

I was using the 19.03 beta (or so I thought, apparently I was actually using the unstable channel) and tried to switch to the 19.03 release version yesterday, which failed.
After cherry-picking the above commit I was able to successfully switch.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59461
base-commit: 88498c0a9ffd5bdc6460e8667fb7626c4b604ed9
