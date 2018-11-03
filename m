From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: hardware.nvidia.package option for selecting nvidia package
Date: Sat, 03 Nov 2018 19:01:18 +0000
Message-ID: <49703.rc230564584@nixpkgs.nixlore.dev>
In-Reply-To: <49703.patch.170ce1595ec5@nixpkgs.nixlore.dev>
References: <49703@nixpkgs.nixlore.dev> <49703.patch.170ce1595ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49703#discussion_r230564584
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -96,6 +78,16 @@ in
>          shows the Intel GPU at "00:02.0", set this option to "PCI:0:2:0".
>        '';
>      };
> +
> +    hardware.nvidia.package = lib.mkOption {
> +      type = lib.types.package;
> +      default = config.boot.kernelPackages.nvidia_x11;
> +      defaultText = "config.boot.kernelPackages.nvidia_x11";

I'm thinking we should also get rid of the aliases and use instead
```
config.boot.kernelPackages.nvidiaPackages.stable
```
