From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Aarch64 Netboot
Date: Sat, 25 Nov 2017 16:45:43 +0000
Message-ID: <32031.rc153049679@nixpkgs.nixlore.dev>
In-Reply-To: <32031@nixpkgs.nixlore.dev>
References: <32031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32031#discussion_r153049679
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -442,7 +442,8 @@ in
>  
>      virtualisation.pathsInNixDB = [ config.system.build.toplevel ];
>  
> -    virtualisation.qemu.options = [ "-vga std" "-usbdevice tablet" ];
> +    virtualisation.qemu.options = [ "-machine gic-version=host" "-cpu host"
> +                                   "-machine virt" "-device virtio-gpu" ];

I'm not sure these are useful, I don't think they ever worked. I plan on removing these changes.
