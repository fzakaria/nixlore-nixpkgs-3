From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: Implement configuration of NVIDIA Optimus via PRIME
Date: Mon, 09 Jul 2018 20:26:43 +0000
Message-ID: <42846.rc201135715@nixpkgs.nixlore.dev>
In-Reply-To: <42846.rc201110566@nixpkgs.nixlore.dev>
References: <42846@nixpkgs.nixlore.dev> <42846.rc201110566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42846#discussion_r201135715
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

I'm not sure about this, I put the three options into the `hardware.nvidia.optimus_prime` section because one enables the Optimus/PRIME feature and the other two define required parameters for using it (bus IDs). I wouldn't want to have this and the existing options like `hardware.nvidiaOptimus.disable` (which I not familiar with) and `hardware.bumblebee` all thrown in the same place. Maybe these two could be moved to somewhere under `hardware.nvidia` since they are both NVidia related? Possibility: `hardware.nvidia.disableOptimus`, `hardware.nvidia.bumblebee` (also: Bumblebee is not a piece of hardware).
