From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Tue, 22 Jan 2019 18:01:41 +0000
Message-ID: <53901.rc249895963@nixpkgs.nixlore.dev>
In-Reply-To: <53901.rc249895176@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev> <53901.rc249895176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#discussion_r249895963
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -107,6 +112,74 @@ def write_entry(profile, generation, machine_id):
> [...]
> +        efi_file_relative = "EFI/nixos/nixos-generation-%d.efi" % (generation)
> +        efi_file = "@efiSysMountPoint@/%s" % (efi_file_relative)
> +
> +    initrd = "%s.initrd.tmp" % (efi_file)
> +    shutil.copyfile(
> +        profile_path(profile, generation, "initrd"),
> +        initrd
> +    )

Ah, ok because of `append-secrets`. Still it would be a good to keep the initrd out of `/boot` to decrease the likely hood of going out of disk-space and because fat32 is not the best filesystem ...
