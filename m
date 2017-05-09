From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gdm on nvidia
Date: Tue, 09 May 2017 07:12:39 +0000
Message-ID: <25621.rc115421207@nixpkgs.nixlore.dev>
In-Reply-To: <25621.patch.e41495c6cbab@nixpkgs.nixlore.dev>
References: <25621@nixpkgs.nixlore.dev> <25621.patch.e41495c6cbab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25621#discussion_r115421207
X-GitHub-Login: Mic92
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

`$(awk '/nvidia-frontend/ { print $1 }' /proc/devices)` is slightly shorter.
