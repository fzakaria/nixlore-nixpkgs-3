From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zfsStable: don't throw with incompatible kernels
Date: Wed, 25 Sep 2019 05:03:18 +0000
Message-ID: <69400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69400
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kernel packages get evaluated because of mergeEqualOption. The current
throw prevents from installing 5.3. I replaced it with a warning
instead.
```
x:371:8:
while evaluating anonymous function at /home/teto/nixpkgs/lib/options.nix:110:23, called from /home/teto/nixpkgs/lib/options.nix:110:10:
while evaluating the attribute 'zfsStable' at /home/teto/nixpkgs/pkgs/os-specific/linux/zfs/default.nix:152:3:
while evaluating 'common' at /home/teto/nixpkgs/pkgs/os-specific/linux/zfs/default.nix:20:12, called from /home/teto/nixpkgs/pkgs/os-specific/linux/zfs/default.nix:152:15:
Linux v5.3 is not yet supported by zfsonlinux v0.8.1.
Try zfsUnstable or set the NixOS option boot.zfs.enableUnstable.
```
###### Motivation for this change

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
GitHub: https://github.com/NixOS/nixpkgs/pull/69400
base-commit: 2202601623faf37a7ed31dfedf4c78ed3931cc7a
