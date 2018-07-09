From: "rimmington" <rimmington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: Implement configuration of NVIDIA Optimus via PRIME
Date: Mon, 09 Jul 2018 00:37:55 +0000
Message-ID: <42846.rc200860883@nixpkgs.nixlore.dev>
In-Reply-To: <42846.patch.f26153754a1b@nixpkgs.nixlore.dev>
References: <42846@nixpkgs.nixlore.dev> <42846.patch.f26153754a1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42846#discussion_r200860883
X-GitHub-Login: rimmington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -26,26 +26,135 @@ let
> [...]
> +    };
> +
> +    hardware.nvidia.optimus_prime.intelBusId = lib.mkOption {
> +      type = lib.types.string;
> +      default = "";
> +      example = "PCI:0:2:0";
> +      description = ''
> +        Bus ID of the NVIDIA GPU. You can find it using lspci; for example if lspci

NVIDIA => Intel?
