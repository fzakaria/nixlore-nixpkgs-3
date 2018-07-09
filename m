From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: Implement configuration of NVIDIA Optimus via PRIME
Date: Mon, 09 Jul 2018 18:53:41 +0000
Message-ID: <42846.rc201110566@nixpkgs.nixlore.dev>
In-Reply-To: <42846.patch.f26153754a1b@nixpkgs.nixlore.dev>
References: <42846@nixpkgs.nixlore.dev> <42846.patch.f26153754a1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42846#discussion_r201110566
X-GitHub-Login: ghost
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

We already have `hardware.nvidiaOptimus` (currently only to disable optimus card). Perhaps you could combine namespaces into something like `hardware.nvidia.optimus`?
