From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Various: Add support for raspberry pi 4.
Date: Sun, 18 Aug 2019 15:16:30 +0000
Message-ID: <66834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66834
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Run NixOS on the Raspberry Pi 4B #63720.

**This pull request has breaking changes that need feedback!**

Changes Mage:

- Bumped WiFi and boot firmware for the raspberry pi.
- Updated the default raspberry pi bootloader to work with the rpi4.
- Bumped the kernel. This encountered an interesting issue: The raspberry pi currently has a single kernel image: `linux_rpi`, which uses different `defconfig` settings depending on architecture. The rpi4 has the same architecture as the rpi3, but should use a different `defconfig` setting. I cannot see how to modify the current kernel package backwards-compatibly to do this. As a result, I've split it into several. Feedback on this would be good. It will break any existing builds using this kernel.

Outstanding issues:

- Uboot support is not available upstream, as far as I can tell.
- The raspberry pi sdcard build is broken, both due to the lack of uboot, and because the issue of selecting the correct kernel.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66834
base-commit: 2ca09a94be5182c8f8cc688eaded558d827312f1
