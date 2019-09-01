From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Sun, 01 Sep 2019 06:38:48 +0000
Message-ID: <66601.rc319745377@nixpkgs.nixlore.dev>
In-Reply-To: <66601.patch.026b6010efb3@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev> <66601.patch.026b6010efb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#discussion_r319745377
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -79,31 +102,27 @@ in
> [...]
> -    hardware.nvidia.optimus_prime.intelBusId = lib.mkOption {
> -      type = lib.types.str;
> -      default = "";
> -      example = "PCI:0:2:0";
> -      description = ''
> -        Bus ID of the Intel GPU. You can find it using lspci; for example if lspci
> -        shows the Intel GPU at "00:02.0", set this option to "PCI:0:2:0".
> +        Note that this option only has any effect if the "nvidiaBeta" driver is specified

Just "nvidia" since #67762?
