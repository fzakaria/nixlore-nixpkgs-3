From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iwlwifi firmware fails to load with kernel 4.12
Date: Tue, 04 Jul 2017 23:25:21 +0000
Message-ID: <27129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27129
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This is a summary from `dmesg | grep -i iwlwifi`:
```
[  211.266516] Intel(R) Wireless WiFi driver for Linux
[  211.266809] iwlwifi 0000:02:00.0: enabling device (0000 -> 0002)
[  211.273676] iwlwifi 0000:02:00.0: Direct firmware load for iwlwifi-8000C-30.ucode failed with error -2
[  211.273802] iwlwifi 0000:02:00.0: Direct firmware load for iwlwifi-8000C-29.ucode failed with error -2
[  211.273815] iwlwifi 0000:02:00.0: Direct firmware load for iwlwifi-8000C-28.ucode failed with error -2
[  211.273826] iwlwifi 0000:02:00.0: Direct firmware load for iwlwifi-8000C-27.ucode failed with error -2
[  211.273836] iwlwifi 0000:02:00.0: Direct firmware load for iwlwifi-8000C-26.ucode failed with error -2
[  211.273846] iwlwifi 0000:02:00.0: Direct firmware load for iwlwifi-8000C-25.ucode failed with error -2
[  211.273856] iwlwifi 0000:02:00.0: Direct firmware load for iwlwifi-8000C-24.ucode failed with error -2
[  211.273866] iwlwifi 0000:02:00.0: Direct firmware load for iwlwifi-8000C-23.ucode failed with error -2
[  211.273877] iwlwifi 0000:02:00.0: Direct firmware load for iwlwifi-8000C-22.ucode failed with error -2
[  211.273878] iwlwifi 0000:02:00.0: no suitable firmware found!
[  211.273879] iwlwifi 0000:02:00.0: minimum version required: iwlwifi-8000C-22
[  211.273880] iwlwifi 0000:02:00.0: maximum version supported: iwlwifi-8000C-30
[  211.273881] iwlwifi 0000:02:00.0: check git://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git
```

Here's the output of `lspci`:
```
02:00.0 Network controller: Intel Corporation Wireless 8260 (rev 3a)
```
Might it be that [this issue](https://github.com/NixOS/nixpkgs/issues/22365#issuecomment-282658013) is somehow related? Humbly summoning @fpletz for advice.

### Steps to reproduce
Have above mentioned wireless controller, and boot kernel 4.12 on NixOS from Git (built on @aszlig's Hydra).

## Technical details

* System: `17.09pre110080.641bd6e0ca-vuizvui (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.11`
* Nixpkgs version: N/A
* Sandboxing enabled: `true`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27129
