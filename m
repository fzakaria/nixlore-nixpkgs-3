From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: Implement configuration of NVIDIA Optimus via PRIME
Date: Mon, 09 Jul 2018 20:29:09 +0000
Message-ID: <42846.rc201136374@nixpkgs.nixlore.dev>
In-Reply-To: <42846.rc201110566@nixpkgs.nixlore.dev>
References: <42846@nixpkgs.nixlore.dev> <42846.rc201110566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42846#discussion_r201136374
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -26,26 +26,136 @@ let
> [...]
> +        Enabling this fixes screen tearing when using Optimus via PRIME (see
> +        <option>hardware.nvidia.optimus_prime.enable</option>. This is not enabled
> +        by default because it is not officially supported by NVIDIA and would not
> +        work with SLI.
> +      '';
> +    };
> +
> +    hardware.nvidia.optimus_prime.enable = lib.mkOption {

Though we might indeed have an optimus subsection, ending up with:
- `hardware.nvidia.optimus.prime`
- `hardware.nvidia.optimus.bumblebee`
- `hardware.nvidia.optimus.disable` (but maybe there is a better name for this)
