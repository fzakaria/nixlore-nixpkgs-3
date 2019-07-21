From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix the vmWithBootloader attribute of nixos
Date: Sun, 21 Jul 2019 00:48:17 +0000
Message-ID: <65133.rc305597817@nixpkgs.nixlore.dev>
In-Reply-To: <65133.patch.9e8d1bf381b7@nixpkgs.nixlore.dev>
References: <65133@nixpkgs.nixlore.dev> <65133.patch.9e8d1bf381b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65133#discussion_r305597817
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -30,17 +30,20 @@ let
> [...]
>      # NOTE: DO NOT shell escape, because this may contain shell variables.
>      commonArgs = "index=${idx},id=${drvId},${driveArgs}";
> -    isSCSI = diskInterface == "scsi";
> -    devArgs = "${diskInterface}-hd,drive=${drvId}";
> -    args = "-drive ${commonArgs},if=none -device lsi53c895a -device ${devArgs}";
> -  in if isSCSI then args else "-drive ${commonArgs},if=${diskInterface}";
> +    devArgs = [ "drive=${drvId}" ] ++ deviceArgs;
> +    cfgMap = {

:+1:
