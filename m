From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: Cannot upgrade Lenovo T460s firmware
Date: Wed, 15 Aug 2018 17:23:38 +0000
Message-ID: <45075.c413270767@nixpkgs.nixlore.dev>
In-Reply-To: <45075@nixpkgs.nixlore.dev>
References: <45075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45075#issuecomment-413270767
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More readable error listing:

0. `util.h:323 get_file(): could not open file "/sys/devices/pci0000:00/firmware_node/uid" for reading: No such file or directory`
1. `linux.c:436 device_get(): parsing pci failed: No such file or directory`
2. `creator.c:194 efi_va_generate_file_device_path_from_esp(): could not get ESP disk info: No such file or directory`
3. `creator.c:383 efi_generate_file_device_path(): could not generate File DP from ESP: No such file or directory`
4. `util.h:323 get_file(): could not open file "/sys/devices/pci0000:00/firmware_node/uid" for reading: No such file or directory`
5. `linux.c:436 device_get(): parsing pci failed: No such file or directory`
6. `creator.c:194 efi_va_generate_file_device_path_from_esp(): could not get ESP disk info: No such file or directory`
7. `creator.c:383 efi_generate_file_device_path(): could not generate File DP from ESP: No such file or directory: failed to efi_generate_file_device_path(/boot/efi/EFI/nixos/fw/fwupd-42f29620-3d63-4f09-950b-9b7055570f28.cap)`
