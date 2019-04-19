From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: Add NVIDIA optimus option to allow external GPUs
Date: Fri, 19 Apr 2019 01:40:16 +0000
Message-ID: <59856.rc276882536@nixpkgs.nixlore.dev>
In-Reply-To: <59856.patch.d67494972d1b@nixpkgs.nixlore.dev>
References: <59856@nixpkgs.nixlore.dev> <59856.patch.d67494972d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59856#discussion_r276882536
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -79,6 +79,14 @@ in
>        '';
>      };
>  
> +    hardware.nvidia.optimus_prime.external_gpu = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = ''
> +	Configure X to allow external NVIDIA GPUs when using optimus.

Please indent this properly
```
description = ''
	 Configure X to allow external NVIDIA GPUs when using optimus.
'';
```

same for below.
