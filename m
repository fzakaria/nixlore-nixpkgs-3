From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: Add NVIDIA optimus option to allow external GPUs
Date: Fri, 19 Apr 2019 05:21:10 +0000
Message-ID: <59856.rc276903685@nixpkgs.nixlore.dev>
In-Reply-To: <59856.patch.d67494972d1b@nixpkgs.nixlore.dev>
References: <59856@nixpkgs.nixlore.dev> <59856.patch.d67494972d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59856#discussion_r276903685
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -134,6 +142,7 @@ in
>        deviceSection = optionalString optimusCfg.enable
>          ''
>            BusID "${optimusCfg.nvidiaBusId}"
> +	  ${optionalString optimusCfg.allowExternalGpu "Option \"AllowExternalGpus\""}

Proper indent here too
