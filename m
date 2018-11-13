From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow cloud-init to support creating btrfs partitions
Date: Tue, 13 Nov 2018 04:38:45 +0000
Message-ID: <50186.rc232895278@nixpkgs.nixlore.dev>
In-Reply-To: <50186.rc232695378@nixpkgs.nixlore.dev>
References: <50186@nixpkgs.nixlore.dev> <50186.rc232695378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50186#discussion_r232895278
X-GitHub-Login: dingxiangfei2009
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

@Mic92 Sure. Sounds like a good idea to me.

I will re-write this as a module in the coming commits of this PR.
