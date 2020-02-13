From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bino3d: use mkDerivation from qt
Date: Thu, 13 Feb 2020 23:01:21 +0000
Message-ID: <80069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80069
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adopted solution from commit 7e0dd3833d51294224ac5f5d8fd375e7935f2d0e

###### Motivation for this change
Does not start. Error Message:
```
[nix-shell:~]$ bino 
bino: [wrn] Could not find the Qt platform plugin "xcb" in ""
bino: [err] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.?
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

@orivej-nixos

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80069
base-commit: a07a8b473c434ceb5c80d20ee6085e2625f0c1d5
