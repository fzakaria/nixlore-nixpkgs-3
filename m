From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub: Add `boot.loader.grub.extraGrubInstallArgs` option
Date: Mon, 15 Jun 2020 15:19:06 +0000
Message-ID: <85895.rc440253421@nixpkgs.nixlore.dev>
In-Reply-To: <85895.patch.8665b5ab9186@nixpkgs.nixlore.dev>
References: <85895@nixpkgs.nixlore.dev> <85895.patch.8665b5ab9186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85895#discussion_r440253421
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -236,6 +237,30 @@ in
>          '';
>        };
>  
> +      extraGrubInstallArgs = mkOption {
> +        default = [ ];
> +        example = [ "--modules=nativedisk ahci pata part_gpt part_msdos diskfilter mdraid1x lvm ext2" ];

From this, it's not immediately clear to me whether separate arguments go in separate string entries, or if it's allowable to have several options together e.g.:

```[ "--boot-directory=/mnt/usb/bugbios --force --allow-floppy /dev/loop0" ]```

or must it be:

```[ "--boot-directory=/mnt/usb/bugbios" "--force" "--allow-floppy /dev/loop0" ]```

?
