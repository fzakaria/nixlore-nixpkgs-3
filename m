From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: Implement configuration of NVIDIA Optimus via PRIME
Date: Sun, 30 Sep 2018 22:31:44 +0000
Message-ID: <42846.rc221476098@nixpkgs.nixlore.dev>
In-Reply-To: <42846.rc201110566@nixpkgs.nixlore.dev>
References: <42846@nixpkgs.nixlore.dev> <42846.rc201110566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42846#discussion_r221476098
X-GitHub-Login: matthewbauer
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

:+1: for hardware.nvidia.optimus.prime. And then eventually move hardware.nvidiaOptimus.disable to hardware.nvidia.optimus.disable, and hardware.bumblebee to hardware.nvidia.bumblebee. We can wait on the latter part though.
