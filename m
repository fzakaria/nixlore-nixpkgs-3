From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Intel iwlwifi stopped working with kernel 4.13
Date: Tue, 26 Sep 2017 12:51:19 +0000
Message-ID: <29806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29806
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When booting with a `4.13` kernel, my wifi card (`AC 8265, REV=0x230`) fails to get its firmware loaded:

```
Sep 26 14:26:54 lenix kernel: iwlwifi 0000:03:00.0: enabling device (0000 -> 0002)
Sep 26 14:26:54 lenix kernel: iwlwifi 0000:03:00.0: Direct firmware load for iwlwifi-8265-33.ucode failed with error -2
Sep 26 14:26:54 lenix kernel: iwlwifi 0000:03:00.0: Direct firmware load for iwlwifi-8265-32.ucode failed with error -2
Sep 26 14:26:54 lenix kernel: iwlwifi 0000:03:00.0: Direct firmware load for iwlwifi-8265-31.ucode failed with error -2
Sep 26 14:26:54 lenix kernel: iwlwifi 0000:03:00.0: Direct firmware load for iwlwifi-8265-30.ucode failed with error -2
Sep 26 14:26:54 lenix kernel: iwlwifi 0000:03:00.0: Direct firmware load for iwlwifi-8265-29.ucode failed with error -2
Sep 26 14:26:54 lenix kernel: iwlwifi 0000:03:00.0: Direct firmware load for iwlwifi-8265-28.ucode failed with error -2
Sep 26 14:26:54 lenix kernel: iwlwifi 0000:03:00.0: Direct firmware load for iwlwifi-8265-27.ucode failed with error -2
Sep 26 14:26:54 lenix kernel: iwlwifi 0000:03:00.0: Direct firmware load for iwlwifi-8265-26.ucode failed with error -2
Sep 26 14:26:54 lenix kernel: iwlwifi 0000:03:00.0: Direct firmware load for iwlwifi-8265-25.ucode failed with error -2
Sep 26 14:26:54 lenix kernel: iwlwifi 0000:03:00.0: Direct firmware load for iwlwifi-8265-24.ucode failed with error -2
Sep 26 14:26:54 lenix kernel: iwlwifi 0000:03:00.0: Direct firmware load for iwlwifi-8265-23.ucode failed with error -2
Sep 26 14:26:54 lenix kernel: iwlwifi 0000:03:00.0: Direct firmware load for iwlwifi-8265-22.ucode failed with error -2
Sep 26 14:26:54 lenix kernel: iwlwifi 0000:03:00.0: no suitable firmware found!
Sep 26 14:26:54 lenix kernel: iwlwifi 0000:03:00.0: minimum version required: iwlwifi-8265-22
Sep 26 14:26:54 lenix kernel: iwlwifi 0000:03:00.0: maximum version supported: iwlwifi-8265-33
Sep 26 14:26:54 lenix kernel: iwlwifi 0000:03:00.0: check git://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git
```
With `4.12`, the firmware load works:

```
Sep 26 14:27:42 lenix kernel: iwlwifi 0000:03:00.0: enabling device (0000 -> 0002)
Sep 26 14:27:42 lenix kernel: iwlwifi 0000:03:00.0: Direct firmware load for iwlwifi-8265-30.ucode failed with error -2
Sep 26 14:27:42 lenix kernel: iwlwifi 0000:03:00.0: Direct firmware load for iwlwifi-8265-29.ucode failed with error -2
Sep 26 14:27:42 lenix kernel: iwlwifi 0000:03:00.0: Direct firmware load for iwlwifi-8265-28.ucode failed with error -2
Sep 26 14:27:42 lenix kernel: iwlwifi 0000:03:00.0: capa flags index 3 larger than supported by driver
Sep 26 14:27:42 lenix kernel: iwlwifi 0000:03:00.0: loaded firmware version 27.541033.0 op_mode iwlmvm
```

@fpletz I appreciate your previous work on this. Do you think our build recipe (`pkgs/os-specific/linux/firmware/firmware-linux-nonfree`) could be changed to only depend on upstream sources + patches that we maintain within nixpkgs?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29806
