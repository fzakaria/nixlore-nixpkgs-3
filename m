From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Run NixOS tests on Darwin
Date: Wed, 10 Jul 2019 14:50:26 +0000
Message-ID: <64578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64578
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It would be great to be able to run NixOS tests on Darwin. Right now building/running NixOS tests fails on Darwin when building the Linux VMs.

If one has a Linux builder available, it should be possible to:
1. Build the Linux VMs on the Linux builder.
1. Run the tests on Darwin as well as running the start scripts (for interacting with the VMs locally) using hvf instead of KVM.

My interpretation is that `build-vms.nix` should be tweaked. `buildVM` should take a Linux package set (`pkgs` with `system = "...-linux"`), and the rest of the build (`driver`, `buildVirtualNetwork`) should take a Darwin package set.

https://github.com/NixOS/nixpkgs/blob/93db55bde5ef7d405c45e76f7304eb3559e80fc4/nixos/lib/build-vms.nix#L30-L43

Then the `qemu` commands should be changed to use `accel=hvf` (instead of `=kvm`) on Darwin.

CC @basvandijk

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64578
