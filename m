From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: Enable `CONFIG_NET_DROP_MONITOR` by default
Date: Mon, 13 Apr 2020 02:08:54 +0000
Message-ID: <85119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85119
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Needed for subscribing to dropped packets (e.g. via `dropwatch`).

On by default in:

* Ubuntu since 2017: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/1660634
* OpenSUSE since 2015: https://lists.opensuse.org/opensuse-kernel/2015-07/msg00040.html
* Fedora as claimed by https://lists.debian.org/debian-kernel/2010/04/msg01031.html
* Arch since before anybody even conceived the great-grandparents of the person who came up with the idea ;-) ([kernel config](https://git.archlinux.org/svntogit/packages.git/tree/trunk/config?h=packages/linux&id=08a7fa88eaa91ef8b0e1f71b496d4097c3702e8d#n1784))

Requested for:

* Debian (but no reply): https://lists.debian.org/debian-kernel/2010/04/msg01031.html

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  - tested on 20.03
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85119
base-commit: a98668b67dda7dbeb632285cb19c9074f143c954
