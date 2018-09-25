From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: fix script syntax and VM args
Date: Tue, 25 Sep 2018 04:13:40 +0000
Message-ID: <34409.rc220054210@nixpkgs.nixlore.dev>
In-Reply-To: <34409.patch.f777d2b719be@nixpkgs.nixlore.dev>
References: <34409@nixpkgs.nixlore.dev> <34409.patch.f777d2b719be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34409#discussion_r220054210
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -97,15 +103,15 @@ let
>            -virtfs local,path=/nix/store,security_model=none,mount_tag=store \
>            -virtfs local,path=$TMPDIR/xchg,security_model=none,mount_tag=xchg \
>            -virtfs local,path=''${SHARED_DIR:-$TMPDIR/xchg},security_model=none,mount_tag=shared \
> +          ${mkDiskIfaceDriveFlag "1" "file=$NIX_DISK_IMAGE,media=disk,cache=writeback,werror=report"} \
>            ${if cfg.useBootLoader then ''
> -            ${mkDiskIfaceDriveFlag "0" "file=$NIX_DISK_IMAGE,cache=writeback,werror=report"} \
> -            ${mkDiskIfaceDriveFlag "1" "file=$TMPDIR/disk.img,media=disk"} \
> +            -boot menu=on \

Why do we need this? If the user wants to have a boot menu, they can still provide additional arguments via command line or within the configuration.
