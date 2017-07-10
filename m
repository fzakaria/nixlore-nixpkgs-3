From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Add frakti to run kubernetes pods in KVM
Date: Mon, 10 Jul 2017 21:21:48 +0000
Message-ID: <21966.rc126540455@nixpkgs.nixlore.dev>
In-Reply-To: <21966.rc126284393@nixpkgs.nixlore.dev>
References: <21966@nixpkgs.nixlore.dev> <21966.rc126284393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21966#discussion_r126540455
X-GitHub-Login: moretea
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

I got it working with kvm actually.
