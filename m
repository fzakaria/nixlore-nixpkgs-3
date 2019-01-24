From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Thu, 24 Jan 2019 02:01:43 +0000
Message-ID: <53901.rc250442957@nixpkgs.nixlore.dev>
In-Reply-To: <53901.patch.f26280e0222b@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev> <53901.patch.f26280e0222b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#discussion_r250442957
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -107,6 +110,105 @@ def write_entry(profile, generation, machine_id):
> [...]
> +        entry_file = "@efiSysMountPoint@/loader/entries/nixos-%s-generation-%d.conf" % (profile, generation)
> +    else:
> +        entry_file = "@efiSysMountPoint@/loader/entries/nixos-generation-%d.conf" % (generation)
> +    efi_file_relative = sb_efi_file_name_relative(profile, generation)
> +    efi_file = "@efiSysMountPoint@/%s" % (efi_file_relative)
> +
> +    try:
> +        sbverify(efi_file)

This is not a valid/safe statement, because:

```
$ sudo rm /nix/var/nix/profiles/system-37-link # latest
$ sudo nixos-rebuild boot
$ sudo rm /nix/var/nix/profiles/system-37-link # latest
$ sudo nixos-rebuild boot --upgrade
$ nix-collect-garbage
```

will make boot option 37 unbootable. Maybe storing it by the hash part of the generation's store path root would work better.
