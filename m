From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Add frakti to run kubernetes pods in KVM
Date: Sat, 08 Jul 2017 15:30:28 +0000
Message-ID: <21966.rc126284393@nixpkgs.nixlore.dev>
In-Reply-To: <21966.patch.d0a552bf8c7f@nixpkgs.nixlore.dev>
References: <21966@nixpkgs.nixlore.dev> <21966.patch.d0a552bf8c7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21966#discussion_r126284393
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/hyperd.nix b/nixos/modules/virtualisation/hyperd.nix
> @@ -0,0 +1,145 @@
> [...]
> +  cfg = config.virtualisation.hyperd;
> +  vswitch = config.virtualisation.vswitch;
> +  configFile = pkgs.writeText "hyperd.conf" ''
> +    Host = unix:///var/run/hyper.sock
> +    Kernel = ${cfg.kernel}
> +    Initrd = ${cfg.initrd}
> +    Bridge = ${cfg.bridge}
> +    BridgeIP =${cfg.bridge_ip}

I added `Hypervisor = libvirt` here, but I guess this should be a config option
