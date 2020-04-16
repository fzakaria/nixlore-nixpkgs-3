From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iwlwifi fails to load firmware on stable kernel (5.4) and latest (5.6)
Date: Thu, 16 Apr 2020 14:47:44 +0000
Message-ID: <85377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85377
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
iwlwifi fails to load the relevant firmware for my device (lspci):
```
28:00.0 Network controller: Intel Corporation Wi-Fi 6 AX200 (rev 1a)
```
This is the relevant dmesg output:
```
[    0.615495] stage-1-init: loading module iwlwifi...
[    0.636726] cfg80211: Loading compiled-in X.509 certificates for regulatory database
[    0.637809] cfg80211: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
[    0.637822] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
[    0.637823] cfg80211: failed to load regulatory.db
[    0.648177] Intel(R) Wireless WiFi driver for Linux
[    0.648178] Copyright(c) 2003- 2015 Intel Corporation
[    0.648223] iwlwifi 0000:28:00.0: enabling device (0000 -> 0002)
[    0.651723] iwlwifi 0000:28:00.0: Direct firmware load for iwlwifi-cc-a0-52.ucode failed with error -2
[    0.651729] iwlwifi 0000:28:00.0: Direct firmware load for iwlwifi-cc-a0-51.ucode failed with error -2
[    0.651733] iwlwifi 0000:28:00.0: Direct firmware load for iwlwifi-cc-a0-50.ucode failed with error -2
[    0.651738] iwlwifi 0000:28:00.0: Direct firmware load for iwlwifi-cc-a0-49.ucode failed with error -2
[    0.651743] iwlwifi 0000:28:00.0: Direct firmware load for iwlwifi-cc-a0-48.ucode failed with error -2
[    0.651748] iwlwifi 0000:28:00.0: Direct firmware load for iwlwifi-cc-a0-47.ucode failed with error -2
[    0.651752] iwlwifi 0000:28:00.0: Direct firmware load for iwlwifi-cc-a0-46.ucode failed with error -2
[    0.651756] iwlwifi 0000:28:00.0: Direct firmware load for iwlwifi-cc-a0-45.ucode failed with error -2
[    0.651761] iwlwifi 0000:28:00.0: Direct firmware load for iwlwifi-cc-a0-44.ucode failed with error -2
[    0.651765] iwlwifi 0000:28:00.0: Direct firmware load for iwlwifi-cc-a0-43.ucode failed with error -2
[    0.651770] iwlwifi 0000:28:00.0: Direct firmware load for iwlwifi-cc-a0-42.ucode failed with error -2
[    0.651774] iwlwifi 0000:28:00.0: Direct firmware load for iwlwifi-cc-a0-41.ucode failed with error -2
[    0.651778] iwlwifi 0000:28:00.0: Direct firmware load for iwlwifi-cc-a0-40.ucode failed with error -2
[    0.651783] iwlwifi 0000:28:00.0: Direct firmware load for iwlwifi-cc-a0-39.ucode failed with error -2
[    0.651783] iwlwifi 0000:28:00.0: no suitable firmware found!
[    0.651799] iwlwifi 0000:28:00.0: minimum version required: iwlwifi-cc-a0-39
[    0.651815] iwlwifi 0000:28:00.0: maximum version supported: iwlwifi-cc-a0-52
[    0.651835] iwlwifi 0000:28:00.0: check git://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git
``` 
**To Reproduce**
Use the following config with a `Wi-Fi 6 AX200` controller (https://www.msi.com/Motherboard/MEG-X570-ACE/Specification to be more precise) on unstable NixOS
```nix
{
#...
boot.kernelPackages = pkgs.linuxPackages_latest;
boot.initrd.kernelModules = [ "iwlwifi" ];
hardware.enableRedistributableFirmware = true;
hardware.enableAllFirmware = true;
hardware.firmware = [ pkgs.wireless-regdb ];
#...
}
```

**Additional context**
I'm really new to NixOS, so the above configuration might be a little bit redundant, or I have missed an option that is required.
This might be related to #68770.

Interestingly WiFi with the NixOS live install ISO (`nixos-plasma5-20.09pre220217.39247f8d04c-x86_64-linux.iso`) did work as expected.

**Metadata**
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.3, NixOS, 20.09pre221322.8686922e68d (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre221322.8686922e68d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85377
