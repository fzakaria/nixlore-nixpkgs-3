From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Tue, 22 Jan 2019 18:09:42 +0000
Message-ID: <53901.rc249898752@nixpkgs.nixlore.dev>
In-Reply-To: <53901.rc249895176@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev> <53901.rc249895176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#discussion_r249898752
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

There could be also a check if `append-secrets` or otherwise we don't need to copy at all.
