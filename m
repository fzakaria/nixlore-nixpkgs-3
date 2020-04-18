From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Sat, 18 Apr 2020 20:06:21 +0000
Message-ID: <85418.rc410744312@nixpkgs.nixlore.dev>
In-Reply-To: <85418.rc409966308@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev> <85418.rc409966308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#discussion_r410744312
X-GitHub-Login: lopsided98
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

It would be possible to keep the `extraInitrd` option, but I wanted to limit complexity and I don't know of any use case for it other than including secrets, which is far better served by the `boot.initrd.secrets` option.

I added the `mkRemovedOptionModule` warning, but I don't know how to explain the conversion process because I have never done it myself.
