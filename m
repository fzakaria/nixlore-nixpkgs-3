From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zfs: fix kernel module cross-compile
Date: Sun, 28 Jul 2019 04:58:28 +0000
Message-ID: <65490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65490
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Allows the ZFS kernel module to be cross-compiled. This enables the use of cross compiled kernels on systems using ZFS.

###### Things done

Some dependencies were removed from the kernel module build (they were only needed by the userspace tools) to avoid having to fix more cross issues than necessary. In the process of working on this PR I fixed the cross-build of `nfs-utils`, so I included it as well.

I also cleaned up some of the patching commands in `preConfigure`, because many were outdated.

At some point in the past, kernel module compression was enabled, which prevents Nix from picking up dependencies of the kernel modules. To fix this, I manually created a file to reference the missing dependencies.

I have been successfully running this on an aarch64 machine for several months.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65490
base-commit: a7d6390804c1f18737f71be62a02799f1b23e9a6
