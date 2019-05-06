From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: add support for memtest86 EFI app
Date: Mon, 06 May 2019 08:48:27 +0000
Message-ID: <61036.rc281104555@nixpkgs.nixlore.dev>
In-Reply-To: <61036.patch.b12ea62ec98b@nixpkgs.nixlore.dev>
References: <61036@nixpkgs.nixlore.dev> <61036.patch.b12ea62ec98b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61036#discussion_r281104555
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -199,6 +208,24 @@ def main():
> [...]
> +            else:
> +                shutil.copy(path, "@efiSysMountPoint@/efi/memtest86/")
> +
> +        memtest_entry_file = "@efiSysMountPoint@/loader/entries/memtest86.conf"
> +        memtest_entry_file_tmp_path = "%s.tmp" % memtest_entry_file
> +        with open(memtest_entry_file_tmp_path, 'w') as f:
> +            f.write(MEMTEST_BOOT_ENTRY)
> +        os.rename(memtest_entry_file_tmp_path, memtest_entry_file)

The above code does the following:

1. Delete `/boot/loader/entries/memtest86.conf` if it exists.
2. Delete the `/boot/efi/memtest86/` directory.  (This is the directory that contains the actual memtest86 UEFI app, called `BOOTX64.efi`.)
3. If `boot.loader.systemd-boot.memtest86.enable` is set to `true`, the `@memtest86@` string will be replaced with the path to the `memtest86-efi` derivation, so the following things will be done.  (If `boot.loader.systemd-boot.memtest86.enable` is set to `false`, none of the following will be done.)
    1. Create the `/boot/efi/memtest86/` directory.
    2. Copy all the files from the `memtest86-efi` derivation to the `/boot/efi/memtest86/`.
    3. Create the `/boot/loader/entries/memtest86.conf` file.

The above is relatively similar to what this script is doing for the actual nixos generation loader files.
