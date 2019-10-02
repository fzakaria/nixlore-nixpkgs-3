From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Wed, 02 Oct 2019 15:55:20 +0000
Message-ID: <66601.rc330632796@nixpkgs.nixlore.dev>
In-Reply-To: <66601.patch.026b6010efb3@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev> <66601.patch.026b6010efb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#discussion_r330632796
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -79,31 +102,23 @@ in
> [...]
>  
> -    hardware.nvidia.optimus_prime.allowExternalGpu = lib.mkOption {
> -      type = lib.types.bool;
> +    hardware.nvidia.prime.sync.allowExternalGpu = mkOption {
> +      type = types.bool;
>        default = false;
>        description = ''
>          Configure X to allow external NVIDIA GPUs when using optimus.

```suggestion
         Configure X to allow external NVIDIA GPUs when using prime.
```
