From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: fix script syntax and VM args
Date: Tue, 25 Sep 2018 04:04:35 +0000
Message-ID: <34409.rc220053328@nixpkgs.nixlore.dev>
In-Reply-To: <34409.patch.f777d2b719be@nixpkgs.nixlore.dev>
References: <34409@nixpkgs.nixlore.dev> <34409.patch.f777d2b719be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34409#discussion_r220053328
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -32,15 +32,21 @@ let
> [...]
> +    commonDriveArgs = "media=disk,id=${drvId},${driveArgs}";
> +    commonInterfaceArgs = "drive=${drvId},id=${dvcId},bootindex=${idx}";
> +  in lib.concatStrings [
> +    "-drive ${commonDriveArgs},if=none "
> +    ''${if isSCSI then
> +        "-device lsi53c895a -device ${diskInterface}-hd,${commonInterfaceArgs}"
> +      else
> +        "-device virtio-blk-pci,scsi=off,${commonInterfaceArgs}"} ''

Why the `''` here? `(if isSCSI then ... else ...)` should be enough.
