From: "lorrinshepard" <lorrinshepard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-firmware: wi-fi severely bottlenecked with MT7925 network card after system rebuild (20261224)
Date: Fri, 01 Jan 2027 03:23:54 +0000
Message-ID: <610034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610034
X-GitHub-Login: lorrinshepard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

after building my nix flake on my Framework 13 Pro laptop and updating my inputs i noticed (upon booting the new generation) that upload and download speeds had slowed considerably.
my upload/download speed on this network is typically ~170Mbps. after this rebuild, i recorded a download speed of approximately ~13Mbps (13x reduction), and an upload speed of effectively zero.

i believe i have narrowed this issue down to a faulty revision of the linux-firmware package. in the broken generation, my flake was on nixpkgs commit ``02a9f7a576edafdffba565cbfd9fabf5996e88f6``, linux-firmware version ``20261224``, and the MT7925 Wi-Fi firmware build ``20261126113102`` (see relevant log output section). i did some research online and tried flipping disable_clc=1 on the ``mt7925_common`` module, but that did not fix anything. 

i did not have the problem, however, after reverting to linux-firmware version 20261124 (where the speed was back to normal), which means that there was probably a regression in linux-firmware 20261224.

i had initially thought it was a kernel fault, because the upgrade that brought me to the broken revision also brought me from kernel 7.3.7 to 7.4.0.
but on both 7.3.11 and 7.4.0, version 20261224 is broken, and on both 7.3.11 and 7.4.0, version 20261124 works. as such, i am deducing that the issue is with linux-firmware, not with the kernel. additionally, others have noted similar regressions following the inclusion of this exact linux-firmware revision (see additional context).

### Steps to reproduce

1. get your hands on a machine with an MT7925 PCIe card (in my case, the RZ717 in a Framework 13 Pro)
2. move your nixpkgs input to a commit that has linux-firmware version 20261224 (in my case, 02a9f7a576edafdffba565cbfd9fabf5996e88f6)
3. rebuild and **power off completely**, then boot into new generation
4. connect to wi-fi and run a speed test (i just used the one in google overview)
5. use linux-firmware from a nixpkgs commit with 20261124 (in my case, dd3cfcafd3168dacca0c76edcb40f60247041ade)
6. rebuild, power off, power on, and run the same speed test to compare

### Minimal reproducer

```nix

```

### Expected behaviour

wi-fi speeds should stay about the same on 20261224 as they did on 20261124

### Screenshots

_No response_

### Relevant log output

```console
# command: sudo dmesg | grep mt7925e
#
# BROKEN STATE (linux-firmware 20261224, linux 7.3.11), note that the second load marked 516s is a manual driver reload.
[    4.841595] mt7925e 0000:c0:00.0: ASIC revision: 79250000
[    4.913217] mt7925e 0000:c0:00.0: MTDS is v2, MTCL says v3; using v2
[    4.913259] mt7925e 0000:c0:00.0: MTGS is v2, MTCL says v3; using v2
[    4.916391] mt7925e 0000:c0:00.0: Loading firmware patch: mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin
[    4.917180] mt7925e 0000:c0:00.0: HW/SW Version: 0x8a108a10, Build Time: 20261126112940a
[    5.257490] mt7925e 0000:c0:00.0: WM Firmware Version: ____000000, Build Time: 20261126113102
[    5.901355] mt7925e 0000:c0:00.0 wlp192s0: renamed from wlan0
[  516.508430] mt7925e 0000:c0:00.0: ASIC revision: 79250000
[  516.582292] mt7925e 0000:c0:00.0: MTDS is v2, MTCL says v3; using v2
[  516.582327] mt7925e 0000:c0:00.0: MTGS is v2, MTCL says v3; using v2
[  516.585401] mt7925e 0000:c0:00.0: Loading firmware patch: mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin
[  516.585973] mt7925e 0000:c0:00.0: HW/SW Version: 0x8a108a10, Build Time: 20261126112940a
[  516.927752] mt7925e 0000:c0:00.0: WM Firmware Version: ____000000, Build Time: 20261126113102
[  517.653688] mt7925e 0000:c0:00.0 wlp192s0: renamed from wlan0

# WORKING STATE (linux-firmware 20261124, linux 7.4.0)
[    4.039611] mt7925e 0000:c0:00.0: ASIC revision: 79250000
[    4.111108] mt7925e 0000:c0:00.0: MTDS is v2, MTCL says v3; using v2
[    4.111120] mt7925e 0000:c0:00.0: MTGS is v2, MTCL says v3; using v2
[    4.113399] mt7925e 0000:c0:00.0: Loading firmware patch: mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin
[    4.114527] mt7925e 0000:c0:00.0: HW/SW Version: 0x8a108a10, Build Time: 20261016232915a
[    4.452910] mt7925e 0000:c0:00.0: WM Firmware Version: ____000000, Build Time: 20261016233029
[    5.095459] mt7925e 0000:c0:00.0 wlp192s0: renamed from wlan0
```

### Additional context

this is not the first time this particular chip (MT7925 w/ the mt7925e driver) has faced regressions after linux-firmware package updates:
https://github.com/pop-os/pop/issues/3995

and to my knowledge, it seems the cachyos people are facing a problem similar to the one i faced today with this exact firmware revision: https://discuss.cachyos.org/t/solved-workaround-bluetooth-broken-after-2026-12-27-update-mediatek-mt7925-linux-firmware-20261224-2/40786 (the wifi slowdown is described later in the thread)

i think it would be prudent to keep this in mind for the next time firmware revisions for this chip are published. this particular revision was merged into NixOS' stable branch 27 minutes after it was merged into master, and less than ten hours after the upstream release ([upstream tag](https://kernel.googlesource.com/pub/scm/linux/kernel/git/firmware/linux-firmware.git/+/refs/tags/20261224), #607167). it is important that proper precautions are taken before merging firmware revisions into stable, especially if those revisions touch on hardware that is demonstrably problematic and finicky on linux. i think that, for the time being, linux-firmware should be moved back to 20261124 on the stable branch.

the inclusion of 20261224 has led to regressions on other devices too. see the open issue #608412

for others facing this problem, here is my workaround.
in your flake's inputs:
```nix
nixpkgs-firmware.url = "github:NixOS/nixpkgs/dd3cfcafd3168dacca0c76edcb40f60247041ade";
``` 

now, pass ``inputs`` through ``specialArgs`` in ``nixosSystem``, and add ``inputs`` to the attribute set pattern at the top of the affected host's main module.
after ``imports``, add this overlay which reverts linux-firmware to what it was in the specified commit:
```nix
  nixpkgs.overlays = [
    (final: prev: {
      inherit (inputs.nixpkgs-firmware.legacyPackages.${prev.stdenv.hostPlatform.system})
        linux-firmware
        ;
    })
  ];
```

rebuild your system, **power off completely**, and boot into the new generation.
i am not convinced that this is a stable configuration that you can permanently rely on, but it did resolve this issue for me.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.4.0, NixOS, 26.11 (Zokor), 26.11.20261230.02a9f7a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/syldd03ay2611rzx51mrvp9mdwy3m6vg-source`

### Notify maintainers

@fpletz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610034
