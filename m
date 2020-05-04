From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] modules/filesystems/zfs: use current kernel
Date: Mon, 04 May 2020 20:20:46 +0000
Message-ID: <86835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86835
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The derivation for zfs currently doesn't pull in the same kernel if `boot.kernel.randstructSeed` is set to a non-zero length string resulting in an extra kernel to build while also basically destroying the purpose of setting a randstructSeed, since the kernel used to build zfs would use a different seed.

Using `callPackage` should also work since `kernel` won't be evaluated until the derivation is called, in which case the kernel would've been updated (I believe), but I'm not sure how that should be done without using a let/in block (which probably should be in `all-packages.nix`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

[1] https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L16933

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86835
base-commit: ee032804f859c45817d971046607765121b38ab5
