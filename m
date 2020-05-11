From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: include systemd power management
Date: Mon, 11 May 2020 17:14:10 +0000
Message-ID: <73530.rc423192798@nixpkgs.nixlore.dev>
In-Reply-To: <73530.rc423168687@nixpkgs.nixlore.dev>
References: <73530@nixpkgs.nixlore.dev> <73530.rc423168687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73530#discussion_r423192798
X-GitHub-Login: eadwu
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

The docs are within each package, so pinning the doc has the possibility of the docs becoming outdated (I'm not sure if there's a link for the "latest" package).

Then again, I could probably do something along the lines of `https://download.nvidia.com/XFree86/Linux-x86_64/${nvidia_x11.version}/README/powermanagement.html` but not sure if a package evaluation should be done just for the option.
