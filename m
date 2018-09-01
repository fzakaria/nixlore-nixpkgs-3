From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fixes i686 installer iso build.
Date: Sat, 01 Sep 2018 17:02:04 +0000
Message-ID: <45910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45910
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #45908

###### What was tested

The legacy boot using `qemu-system-i386 -m 1024 -cdrom result/iso/*.iso`, and also using the x86_64 variant of qemu.

###### What was **not** tested

EFI; while the file is at the right location, I have no 32 bit efi, and copying the 32 bit efi file at the bootx64.efi location won't make this work. I do not know how to boot a 32 bit EFI with QEMU, and initial searches weren't good in finding options.

The risks of having a 32-bit only EFI boot is low enough, though, but it would be better to have it be tested.


###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - 🆖 macOS
   - ⬜ other Linux distributions
- ⬜ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ⬜ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ✔️ Tested execution of all binary files (usually in `./result/bin/`) → **the iso itself**
- ⬜ Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45910
base-commit: bae886a95189e041440c70ceb468c3157f3fa50f
