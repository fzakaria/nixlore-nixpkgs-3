From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Fri, 17 Apr 2020 03:06:14 +0000
Message-ID: <85418.rc409966308@nixpkgs.nixlore.dev>
In-Reply-To: <85418.patch.14eceb59915d@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev> <85418.patch.14eceb59915d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#discussion_r409966308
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

Looks good to me; I'll try to test soon. A nitpick: if we're going to remove the `extraInitrd` option then it'd be good to add a `mkRemovedOptionModule` so people get error messages that point them to the right place and we can avoid repeating #41608; e.g.:

```nix
{
  imports = [
    (mkRemovedOptionModule [ "boot" "loader" "grub" "extraInitrd" ] ''
      ...some brief pointer to the initrd secrets options/docs, maybe with conversion example...
    '')
  ];
}
```



Another option would be to just leave in support for `extraInitrd` for now to give people time to migrate; I don't have strong feelings about this since I don't use GRUB, and I guess breaking compatibility saves adding deprecation warnings. But the `zcat | cpio` dance to extract pre-baked secrets in this format is a little arcane, so it'd be nice to document it.
