From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wireguard-tools 1.0.20191226 / wireguard 0.0.20191226
Date: Fri, 27 Dec 2019 16:40:04 +0000
Message-ID: <76578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76578
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There has been a wireguard repo reorg as a result of it's acceptance into `net-next`. More details [here](https://lists.zx2c4.com/pipermail/wireguard/2019-December/004711.html).

The kernel module and userspace tools now live in separate repos and are versioned separately.

The announcements for the module and tools releases are here:

https://lists.zx2c4.com/pipermail/wireguard/2019-December/004796.html
https://lists.zx2c4.com/pipermail/wireguard/2019-December/004787.html

There should be no functional changes as a part of these releases.

I have also added myself as a package maintainer :).

*tests performed*

- `nix-build nixos/tests/wireguard/*` passes
- `nix-build nixos/tests/systemd-networkd-wireguard.nix` passes
- `nix-review rev 6332c4ac92f151a9cff77c6596470fff1b332069` passes

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @elseym @ericsagnes @Mic92  @zx2c4  @globin  @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76578
base-commit: 3d740ef586fb6990a6baeb3e0ca6c1486ee842f8
