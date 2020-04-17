From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Fri, 17 Apr 2020 09:40:29 +0000
Message-ID: <85418.rc410111498@nixpkgs.nixlore.dev>
In-Reply-To: <85418.rc409966308@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev> <85418.rc409966308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#discussion_r410111498
X-GitHub-Login: symphorien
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

~Is this option fundamentally incompatible with the new mechanism ?~
~Also: this requires release notes, no just a warning, as it makes systems unbootable.~
Edit: sorry, I hadn't looked at the diff good enough.
