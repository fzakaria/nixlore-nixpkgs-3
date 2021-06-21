From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Mon, 21 Jun 2021 00:03:57 +0000
Message-ID: <66601.rc655008112@nixpkgs.nixlore.dev>
In-Reply-To: <66601.patch.026b6010efb3@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev> <66601.patch.026b6010efb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#discussion_r655008112
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -34,26 +34,57 @@ let
> [...]
> +      example = "PCI:0:2:0";
> +      description = ''
> +        Bus ID of the Intel GPU. You can find it using lspci; for example if lspci
> +        shows the Intel GPU at "00:02.0", set this option to "PCI:0:2:0".
> +      '';
> +    };
> +
> +    hardware.nvidia.prime.sync.enable = mkOption {

@eadwu and others:

Soes `prime.sync` have anything to do with *PRIME Synchronization*? ([Arch wiki link](https://wiki.archlinux.org/title/PRIME#PRIME_synchronization) and [NVIDIA link](https://forums.developer.nvidia.com/t/prime-and-prime-synchronization/44423))

Or is it just the old name for "Optimus Prime's sync mode" as described in https://nixos.wiki/wiki/Nvidia#sync_mode ?

If the former, we should probably rename it, or at write this in the docs here and into the NixOS wiki.

Do you know?
