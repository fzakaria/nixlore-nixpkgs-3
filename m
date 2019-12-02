From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP]: initialRamdisk: Use systemd for initrd's /init
Date: Mon, 02 Dec 2019 17:23:32 +0000
Message-ID: <74842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74842
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- This parallelizes early boot.
- Systemd generators like the cryptsetup and fstab ones can be used to handle mounting and prompting for passwords.
- Plymouth can start much earlier, in early boot, making the boot graphics much cleaner.
- Systemd services from other packages can be used.
- systemd-ask-password can be used.

**NOTE:** This is a WIP. I'm opening this PR now mostly for feedback on the concept.

###### Things done

- [x] Set initrd's `/init` to the `systemd` binary.
- [x] Use `systemctl switch-root` instead of `switch_root`.
- [x] Minimize the size inflation. Currently this only inflates a base initrd by 1M. I'd like to get this down further though.
- [ ] Switch to fstab and crypttab generators.
- [ ] Make sure none of the NixOS tests have broken.
- [ ] Start plymouth in initrd.
- [ ] Use systemd for setting up the initrd network stack.
- [ ] Offer a trivial NixOS module interface for adding packages' systemd services to initrd.
- [ ] Use systemd's emergency.target on failure to boot.

---

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74842
base-commit: 9974c079152df7551896ab477524230278ee1b3f
