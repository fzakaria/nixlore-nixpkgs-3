From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] memtest86-efi: backport to 19.03
Date: Tue, 21 May 2019 13:59:03 +0000
Message-ID: <61806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61806
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR backports the following PRs to 19.03:

- #60967: memtest86-efi: init at 8.0
- #61036: nixos/systemd-boot: add support for memtest86 EFI app
- #60024: libguestfs-with-appliance: Add package for libguesfs containing libguestfs appliances (this is needed for the memtest86-efi derivation)

These PRs do two big things:

1. Create a memtest86-efi derivation for the newer unfree version of Memtest86 that supports running on UEFI.
2. Add a NixOS option to install the Memtest86 EFI app so it is available from the `systemd-boot` menu.

###### Motivation for this change

The above PRs have all been merged into `master`.  I wanted this functionality available in 19.03 as well.

You can try building the memtest86-efi command with the following, as long as you have this PR checked out:
```console
$ nix-build -A memtest86-efi
```
You can test installing the memtest86 EFI app with the following nixos setting:
```nix
{ config, pkgs, ...}:

{
  boot.loader.systemd-boot.memtest86.enable = true;
}
```
Although you need to be using `systemd-boot` for this to work.

Also, you need `allowUnfree` set to `true` for both of these to work.

Pinging @c0bw3b and @JohnAZoidberg since they were nice enough to do reviews for the above PRs.  Also pinging @Lassulus and @matthewbauer since they merged in the above PRs.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61806
base-commit: 112f522d48c51b6c9b785f0d975eb1f7694dc42a
