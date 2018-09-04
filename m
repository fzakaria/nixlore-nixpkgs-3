From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zfs-unstable: 2018-08-13 -> 2018-09-02
Date: Tue, 04 Sep 2018 19:08:42 +0000
Message-ID: <46055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46055
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I encountered a kernel panic when shutting down the system using zfs-unstable in combination with encryption and a volume with `sync=disabled` (which is suggested in https://nixos.wiki/wiki/NixOS_on_ZFS#Encrypted_ZFS ).

The bug was reported (https://github.com/zfsonlinux/zfs/issues/7753) to zfs, they invesigated it on a NixOS VM and a fix was merged (https://github.com/zfsonlinux/zfs/pull/7795).

This PR pushes zfs-unstable to the current master. I've run the tests with `nix-build zfs.nix -A unstable` in nixpkgs/nixos/tests.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46055
base-commit: 16e776fde7130e9722e400a1606ba79526359898
