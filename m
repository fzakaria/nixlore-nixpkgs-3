From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: include systemd power management
Date: Mon, 11 May 2020 16:35:09 +0000
Message-ID: <73530.rc423168687@nixpkgs.nixlore.dev>
In-Reply-To: <73530.patch.9a269f555a64@nixpkgs.nixlore.dev>
References: <73530@nixpkgs.nixlore.dev> <73530.patch.9a269f555a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73530#discussion_r423168687
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -52,6 +52,15 @@ in
> [...]
>  
>    options = {
> +    hardware.nvidia.powerManagement.enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Experimental power management through systemd. For more information, see
> +        the NVIDIA docs, on Chapter 21. Configuring Power Management Support.

If these docs are publicly available, then a link would be nice.
