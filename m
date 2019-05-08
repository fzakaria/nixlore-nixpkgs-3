From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] memtest86+: update / remove legacy memtest86
Date: Wed, 08 May 2019 15:21:09 +0000
Message-ID: <61147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61147
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Legacy `memtest86` was broken since 16.09 and we are already using `memtest86+` from coreboot through `boot.loader.grub.memtest86.enable`.
Coreboot marked a more recent commit as stable and called it `5.01 coreboot 002` (we were actually shipping `5.01 coreboot 001` up to now). I tested building and running it in a x64 NixOS VM without issue.

This memtest is intended for BIOS-systems only.
The newer `memtest86-efi` from PassMark will be available for UEFI systems (see #60967).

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
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61147
base-commit: 81e075ab56feb141c4fc89c6a3d79bb447350879
