From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] np2kai: init at 0.86rev22
Date: Sun, 08 Sep 2019 21:44:05 +0000
Message-ID: <68328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68328
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Adding Neko Project 2 kai: A feature-rich, cross-platform PC-98 Series emulator.

Includes 2 versions:
- a cross-platform SDL one and
- a Linux-only X11 one.

I assume the non-Linux SDL versions compile fine, I can only test the Linux one.

I'm not sure on the `stdenv.hostPlatform.isXXX` stuff, or how strict I should define the platform.

Tested with proper BIOS files + a hard drive image, appears to run fine.

---

The repo (as well as libretro fork) includes a libretro port of the emulator, how would I go about to add that?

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68328
base-commit: 3d4c307b302ec5cc3d5a38a35cb8aac07ba963dd
