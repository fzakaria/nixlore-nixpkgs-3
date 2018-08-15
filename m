From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fwupd: Cannot upgrade Lenovo T460s firmware
Date: Wed, 15 Aug 2018 17:20:09 +0000
Message-ID: <45075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45075
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`fwupdmgr` fails to upgrade my T460s firmware.

### Steps to reproduce

```sh
$ sudo fwupmgr get-devices
# ...
20F9CTO1WW System Firmware
  DeviceId:             444a229da2b21bc0d24faf814d1c58c5bff3315f
  Guid:                 42f29620-3d63-4f09-950b-9b7055570f28
  Guid:                 230c8b18-8d9b-53ec-838b-6cfc0383493a
  Plugin:               uefi
  Flags:                internal|updatable|require-ac|supported|registered|needs-reboot
  Version:              0.1.33
  VersionLowest:        0.1.22
  Icon:                 computer
  Created:              2018-08-14
  Modified:             2018-08-15
  UpdateState:          failed
  UpdateError:          {error #0} util.h:323 get_file(): could not open file "/sys/devices/pci0000:00/firmware_node/uid" for reading: No such file or directory	{error #1} linux.c:436 device_get(): parsing pci failed: No such file or directory	{error #2} creator.c:194 efi_va_generate_file_device_path_from_esp(): could not get ESP disk info: No such file or directory	{error #3} creator.c:383 efi_generate_file_device_path(): could not generate File DP from ESP: No such file or directory	{error #4} util.h:323 get_file(): could not open file "/sys/devices/pci0000:00/firmware_node/uid" for reading: No such file or directory	{error #5} linux.c:436 device_get(): parsing pci failed: No such file or directory	{error #6} creator.c:194 efi_va_generate_file_device_path_from_esp(): could not get ESP disk info: No such file or directory	{error #7} creator.c:383 efi_generate_file_device_path(): could not generate File DP from ESP: No such file or directory: failed to efi_generate_file_device_path(/boot/efi/EFI/nixos/fw/fwupd-42f29620-3d63-4f09-950b-9b7055570f28.cap)
# ...
```

```sh
$ sudo fwupdmgr update
Downloading 0.1.37 for 20F9CTO1WW System Firmware...
Fetching firmware https://fwupd.org/downloads/46c382fbcc171b023b66b0f579a7f7ff31d90ff9-Lenovo-ThinkPad-T460s-SystemFirmware-1.37.cab
Downloading…           [***************************************]
Updating 0.1.37 on 20F9CTO1WW System Firmware...
Decompressing…         [***************************************]
Authenticating…        [***************************************]
Scheduling…            [***************************************]
{error #0} util.h:323 get_file(): could not open file "/sys/devices/pci0000:00/firmware_node/uid" for reading: No such file or directory	{error #1} linux.c:436 device_get(): parsing pci failed: No such file or directory	{error #2} creator.c:194 efi_va_generate_file_device_path_from_esp(): could not get ESP disk info: No such file or directory	{error #3} creator.c:383 efi_generate_file_device_path(): could not generate File DP from ESP: No such file or directory	{error #4} util.h:323 get_file(): could not open file "/sys/devices/pci0000:00/firmware_node/uid" for reading: No such file or directory	{error #5} linux.c:436 device_get(): parsing pci failed: No such file or directory	{error #6} creator.c:194 efi_va_generate_file_device_path_from_esp(): could not get ESP disk info: No such file or directory	{error #7} creator.c:383 efi_generate_file_device_path(): could not generate File DP from ESP: No such file or directory	{error #8} util.h:323 get_file(): could not open file "/sys/devices/pci0000:00/firmware_node/uid" for reading: No such file or directory	{error #9} linux.c:436 device_get(): parsing pci failed: No such file or directory	{error #10} creator.c:194 efi_va_generate_file_device_path_from_esp(): could not get ESP disk info: No such file or directory	{error #11} creator.c:383 efi_generate_file_device_path(): could not generate File DP from ESP: No such file or directory: failed to efi_generate_file_device_path(/boot/efi/EFI/nixos/fw/fwupd-42f29620-3d63-4f09-950b-9b7055570f28.cap)
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0, NixOS, 18.09pre149044.6afd19e699c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre149044.6afd19e699c"`
 - channels(tad): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45075
