From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gdm on nvidia
Date: Tue, 09 May 2017 17:34:08 +0000
Message-ID: <25621.rc115551860@nixpkgs.nixlore.dev>
In-Reply-To: <25621.rc115421207@nixpkgs.nixlore.dev>
References: <25621@nixpkgs.nixlore.dev> <25621.rc115421207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25621#discussion_r115551860
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -61,11 +63,16 @@ in
> [...]
> +    boot.kernelModules = [ "nvidia-uvm" ] ++
> +      lib.optionals config.services.xserver.enable [ "nvidia" "nvidia_modeset" "nvidia_drm" ];
> +
>  
>      # Create /dev/nvidia-uvm when the nvidia-uvm module is loaded.
>      services.udev.extraRules =
>        ''
> +        KERNEL=="nvidia", RUN+="${pkgs.stdenv.shell} -c 'mknod -m 666 /dev/nvidiactl c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 255'"

I wanted to stay consistent with the already present rule for `nvidia-uvm`. And `awk` is not in the path of udev service that will execute this.
