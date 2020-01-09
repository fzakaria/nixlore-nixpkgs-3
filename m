From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia : added nvidia-persistenced
Date: Thu, 09 Jan 2020 00:17:55 +0000
Message-ID: <77054.rc364507432@nixpkgs.nixlore.dev>
In-Reply-To: <77054.patch.89a8a31bf36f@nixpkgs.nixlore.dev>
References: <77054@nixpkgs.nixlore.dev> <77054.patch.89a8a31bf36f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77054#discussion_r364507432
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -106,6 +107,14 @@ in
> [...]
>        '';
>      };
> +
> +    hardware.nvidia.nvidiaPersistenced = mkOption {
> +      default = false;
> +      type = types.bool;
> +      description = ''
> +        Update for NVIDA GPU headless mode, i.e. nvidia-persistenced.

Update comment to saying that it ensures all GPUs stay awake even during headless mode.
