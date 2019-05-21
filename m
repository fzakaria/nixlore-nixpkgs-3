From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] multipath-tools: 0.6.2 -> 0.8.1 (cont. https://github.com/NixOS/nixpkgs/pull/61824)
Date: Tue, 21 May 2019 18:39:07 +0000
Message-ID: <61828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61828
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on https://github.com/NixOS/nixpkgs/pull/61824. I am not sure if this PR would be mergaable as is so I have split in two.

###### Motivation for this change
Also fixing library detection in Makefile. In the previous and the current
version `/usr/include` was hardcoded in Makefile. I have tested that all
optional features are found during build. Excerpt from build output:

    Checking for dm_task_no_flush in /nix/store/d2x72ihg707mdjvbjz3n4s9v02syr86y-lvm2-2.03.01/include/libdevmapper.h ... yes
    Checking for dm_task_set_cookie in /nix/store/d2x72ihg707mdjvbjz3n4s9v02syr86y-lvm2-2.03.01/include/libdevmapper.h ... yes
    Checking for udev_monitor_set_receive_buffer_size in /nix/store/jvm37ymza8h2l74p0j0l3hxwwsnrha1l-systemd-239.20190219-dev/include/libudev.h ... yes
    Checking for dm_task_deferred_remove in /nix/store/d2x72ihg707mdjvbjz3n4s9v02syr86y-lvm2-2.03.01/include/libdevmapper.h ... yes
    Checking if /nix/store/rz560c4bc3czwzzlli1z2az7hxp8axlh-linux-headers-4.19.16/include/linux/nvme_ioctl.h exists ... yes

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
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61828
base-commit: e380ef398761206954e51426d16a328eaba27fce
