From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: fix script syntax and VM args
Date: Tue, 25 Sep 2018 04:18:48 +0000
Message-ID: <34409.rc220054677@nixpkgs.nixlore.dev>
In-Reply-To: <34409.patch.f777d2b719be@nixpkgs.nixlore.dev>
References: <34409@nixpkgs.nixlore.dev> <34409.patch.f777d2b719be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34409#discussion_r220054677
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -97,15 +103,15 @@ let
> [...]
> +            ${mkDiskIfaceDriveFlag "0" "file=$TMPDIR/disk.img,media=disk"} \
>              ${if cfg.useEFIBoot then ''
>                -pflash $TMPDIR/bios.bin \
>              '' else ''
> -            ''}
> -          '' else ''
> -            ${mkDiskIfaceDriveFlag "0" "file=$NIX_DISK_IMAGE,cache=writeback,werror=report"} \
> +            \''}

This makes it pretty much unreadable, why not `${optionalString cfg.useEFIBoot "-pflash $TMPDIR/bios.bin"} \`?
