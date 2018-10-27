From: "tathougies" <tathougies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] musl-utils: init at 1.1.20
Date: Sat, 27 Oct 2018 06:21:14 +0000
Message-ID: <49218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49218
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

musl-utils: init at 1.1.20

Glibc provides several utilities that must exist to have a bootable system. Musl is an alternative C library ideal for embedded systems. However, it does not contain these utilities. Alpine Linux is a musl-based distribution that maintains versions of these utilities for Musl.

This is part of work I've started to get NixOS building with Musl for my ODROID-XU4 ARM device. I've confirmed these utilities work on the device, but you won't be able to build NixOS for this device with just this change. I hope this change is welcome, and I would like to bring mainline nixpkgs up to par with my branch.

I'm happy to maintain this as well!

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ~~[ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`~~
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49218
base-commit: 591ba7335bae245733777c1c4eeedb4d34ef57af
