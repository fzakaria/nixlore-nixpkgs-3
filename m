From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Sat, 18 Apr 2020 20:14:24 +0000
Message-ID: <85418.rc410745064@nixpkgs.nixlore.dev>
In-Reply-To: <85418.rc409966308@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev> <85418.rc409966308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#discussion_r410745064
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -292,19 +293,6 @@ in
> [...]
> -          The path to a second initramfs to be supplied to the kernel.
> -          This ramfs will not be copied to the store, so that it can
> -          contain secrets such as LUKS keyfiles or ssh keys.
> -          This implies that rolling back to a previous configuration
> -          won't rollback the state of this file.
> -        '';
> -      };
> -

Something like:

```
To migrate to the new initrd secrets system, extract the extraInitrd
archive into your main filesystem:

  # zcat /boot/extra_initramfs.gz | cpio -idvmD /etc/secrets/initrd
  /path/to/secret1
  /path/to/secret2

then replace boot.loader.grub.extraInitrd with boot.initrd.secrets:

  boot.initrd.secrets = {
    "/path/to/secret1" = "/etc/secrets/initrd/path/to/secret1";
    "/path/to/secret2" = "/etc/secrets/initrd/path/to/secret2";
  };

See the boot.initrd.secrets option documentation for more information.
```
