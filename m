From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd doesn't work for EFI updates
Date: Mon, 10 Dec 2018 20:38:01 +0000
Message-ID: <39386.c445963678@nixpkgs.nixlore.dev>
In-Reply-To: <39386@nixpkgs.nixlore.dev>
References: <39386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39386#issuecomment-445963678
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the following on my Dell XPS 15:

```
No upgrades for XPS 15 9560 TPM 2.0, current is 1.3.2.8: 1.3.1.0=older
Downloading 0.1.12.1 for XPS 15 9560 System Firmware...
Decompressing…         [***************************************]
Authenticating…        [***************************************]
Updating XPS 15 9560 System Firmware from 0.1.5.0 to 0.1.12.1… ]
Scheduling…            [***************************************]
{error #0} linux.c:389 device_get(): readlink of /sys/block/nvme0n1/device/driver failed: No such file or directory     
{error #1} util.h:323 get_file(): could not open file "/sys/class/block/nvme0n1/eui" for reading: No such file or directory   
{error #2} util.h:323 get_file(): could not open file "/sys/class/block/nvme0n1/device/eui" for reading: No such file or directory      
{error #3} linux.c:436 device_get(): parsing nvme failed: No such file or directory   
{error #4} creator.c:194 efi_va_generate_file_device_path_from_esp(): could not get ESP disk info: No such file or directory 
{error #5} creator.c:383 efi_generate_file_device_path(): could not generate File DP from ESP: No such file or directory: failed to efi_generate_file_device_path(/boot/EFI/nixos/fw/fwupd-34578c72-11dc-4378-bc7f-b643866f598c.cap)
```

I will look into the comments to see if anything works, could this be the same issue?
