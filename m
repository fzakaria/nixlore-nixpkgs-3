From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix the vmWithBootloader attribute of nixos
Date: Sun, 21 Jul 2019 00:52:33 +0000
Message-ID: <65133.rc305597898@nixpkgs.nixlore.dev>
In-Reply-To: <65133.patch.9e8d1bf381b7@nixpkgs.nixlore.dev>
References: <65133@nixpkgs.nixlore.dev> <65133.patch.9e8d1bf381b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65133#discussion_r305597898
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -98,14 +101,14 @@ let
>            -virtfs local,path=$TMPDIR/xchg,security_model=none,mount_tag=xchg \
>            -virtfs local,path=''${SHARED_DIR:-$TMPDIR/xchg},security_model=none,mount_tag=shared \
>            ${if cfg.useBootLoader then ''
> -            ${mkDiskIfaceDriveFlag "0" "file=$NIX_DISK_IMAGE,cache=writeback,werror=report"} \
> -            ${mkDiskIfaceDriveFlag "1" "file=$TMPDIR/disk.img,media=disk"} \
> +            ${mkDiskIfaceDriveFlag "0" "file=$NIX_DISK_IMAGE,cache=writeback,werror=report" []} \
> +            ${mkDiskIfaceDriveFlag "1" "file=$TMPDIR/disk.img,media=disk" [ "bootindex=1" ]} \

(note) if you wondered what this meant:

→ https://github.com/qemu/qemu/blob/master/docs/bootindex.txt

No need to add a comment. Just helping other reviewers.

> If the bootindex property is not set for a device, it gets lowest boot priority. There is no particular order in which devices with unset bootindex property will be considered for booting, but they will still be bootable.
