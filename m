From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Add SOPINE / PINE A64-LTS bootloader
Date: Mon, 11 Dec 2017 02:14:28 +0000
Message-ID: <32553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32553
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change

Adds the necessary packages to build the bootloader for both the [SOPINE](https://www.pine64.org/?page_id=1491) and [PINE A64-LTS](https://www.pine64.org/?page_id=46823) boards.

> Confusingly, the **PINE A64-LTS** is basically 1:1 compatible with SOPINE, but not with other PINE A64 boards. Upstream projects generally use *sopine* as the name for both compatible platforms.

NixOS (upstream Linux) isn't working 100% with these boards, but the upstream u-boot already has support for the boards. Leaving the configuration out isn't really helpful. Whilst Linux isn't working 100%, the stock, untouched, `sd-image-aarch64` image boots, serial works, and USB ethernet makes this board workable enough that this is what I'm using for aarch64 development, preferred over the raspi 3. (The eMMC module makes a big difference in usability over even the faster SD cards.) From there, support should only get better, hopefully.

##### Arm Trusted Firmware

Arm Trusted Firmware is a dependency ([seemingly](http://git.denx.de/?p=u-boot.git;a=blob;f=board/sunxi/README.sunxi64;h=c492f749b8bbe3a7418f29fa4050dee9251c64fb;hb=HEAD#l29)) needed by u-boot.

**I have not tested (used) the QEMU build.** It does build, though. This was added mainly because otherwise I couldn't test the default build instructions, as the Allwinner ATF comes from a fork.

Now, that derivation might frighten or sicken you. I bodged this together, inspired by the u-boot configuration. **Tell me what I should have done instead and I will fix it.** I'm not used to derivations and overriding, this looked like the easiest way to keep everything together while the builds are mostly identical.

##### u-boot

There's nothing fancy in there, except for one patch. That patch is needed only to make u-boot load the right device tree (dtb). This is because in u-boot, pine64-plus is good enough for all the pine64-plus, sopine and the PINE A64-LTS.  Linux, in the other hand, has different DTBs for those platforms. Since u-boot will use the name of the DTB used to build the bootloader to load the DTB for the kernel, this is the simplest way to do it. This should be upstreamed (yes, by me) to u-boot, unless an u-boot expert here tells me there's a more elegant way.

> [Here's the build, if needed](https://stuff.samueldr.com/nixos/uboot-sopine_baseboard_defconfig-2017.11.nixpkgs.20171211.d6d9c235120c1809e7b3c8f775832441c53fcfc6.u-boot-sunxi-with-spl.bin)

#### Things done


- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] ~~macOS~~
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] ~~Tested execution of all binary files (usually in `./result/bin/`)~~
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

* * *

Paging @dezgeg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32553
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
