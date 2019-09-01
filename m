From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Sun, 01 Sep 2019 06:39:34 +0000
Message-ID: <66601.rc319745398@nixpkgs.nixlore.dev>
In-Reply-To: <66601.patch.026b6010efb3@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev> <66601.patch.026b6010efb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#discussion_r319745398
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -115,12 +134,15 @@ in
> [...]
> +        assertion = primeEnabled -> pCfg.nvidiaBusId != "" && pCfg.intelBusId != "";
>          message = ''
> -          When NVIDIA Optimus via PRIME is enabled, the GPU bus IDs must configured.
> +          When NVIDIA PRIME is enabled, the GPU bus IDs must configured.
>          '';
>        }
> +      {
> +        assertion = offloadCfg.enable -> versionAtLeast nvidia_x11.version "435.17";

Perhaps 435.21 is a better choice?
