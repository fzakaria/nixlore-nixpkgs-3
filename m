From: "zarybnicky" <zarybnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iwlwifi doesn't recognize adapter after upgrade to 4.14.92
Date: Wed, 16 Jan 2019 10:41:40 +0000
Message-ID: <54041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54041
X-GitHub-Login: zarybnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After upgrading from `nixos-18.09.1853.c2950341d03` to `nixos-18.09.1898.001b34abcb4`, my system doesn't detect my wifi adapter (Intel 8260) anymore. The interesting thing about this is that `lspci` and `lshw` still recognize the device, but it doesn't have a network interface name.

The adapter is not disabled in BIOS, it's enabled via rfkill as well, playing around with `boot.kernelModules`, `hardware.enableRedistributableFirmware`, or upgrading BIOS (I had a year old one) didn't fix the problem either, so I'm out of options.

Looking at the commits in between the versions, I see only a routine bump of kernel's patch version (4.14.91 -> 4.14.92) that could do something like this...

dmesg output before:
```
$ dmesg | grep iwl
[    3.087305] iwlwifi 0000:04:00.0: loaded firmware version 34.0.1 op_mode iwlmvm
[    3.190180] iwlwifi 0000:04:00.0: Detected Intel(R) Dual Band Wireless AC 8260, REV=0x208
[    3.266403] iwlwifi 0000:04:00.0: base HW address: f0:d5:bf:70:ad:fa
[    3.345452] ieee80211 phy0: Selected rate control algorithm 'iwl-mvm-rs'
[    3.446396] iwlwifi 0000:04:00.0 wlp4s0: renamed from wlan0
[   13.160622] iwlwifi 0000:04:00.0 wlp4s0: disabling HT as WMM/QoS is not supported by the AP
[   13.160625] iwlwifi 0000:04:00.0 wlp4s0: disabling VHT as WMM/QoS is not supported by the AP
```

dmesg output after:
```
$ dmesg | grep iwl
[    0.8105621] iwlwifi 0000:04:00.0: loaded firmware version 34.0.1 op_mode iwlmvm
```

### Steps to reproduce
Upgrading from `nixos-18.09.1853.c2950341d03` to `nixos-18.09.1898.001b34abcb4` is what triggered this, that is from commit c2950341d038995bf46a7b72db961bb3d3e9ac12 to 001b34abcb4d7f5cade707f7fd74fa27cbabb80b.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.91, NixOS, 18.09.1853.c2950341d03 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(inuits): `"unstable-19.03pre166308.626233eee6e"`
 - channels(root): `"nixos-18.09.1922.97e0d53d669, unstable-19.03pre166308.626233eee6e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54041
