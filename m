From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow cloud-init to support creating btrfs partitions
Date: Mon, 12 Nov 2018 15:14:24 +0000
Message-ID: <50186.rc232695378@nixpkgs.nixlore.dev>
In-Reply-To: <50186.patch.a5c74762cbe9@nixpkgs.nixlore.dev>
References: <50186@nixpkgs.nixlore.dev> <50186.patch.a5c74762cbe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50186#discussion_r232695378
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/cloud-init.nix b/nixos/modules/services/system/cloud-init.nix
> @@ -3,7 +3,16 @@
>  with lib;
>  
>  let cfg = config.services.cloud-init;
> -    path = with pkgs; [ cloud-init nettools utillinux e2fsprogs shadow openssh iproute ];
> +    path = with pkgs; [
> +      btrfs-progs

`btrfs-progs` adds like `3.5mb`. I think we can add an option called `btrfs.enable` (default: false) and an option `ext4.enable` (default: true).
