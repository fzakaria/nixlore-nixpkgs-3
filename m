From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: Wrap packages required to run containers
Date: Wed, 29 Apr 2020 06:56:56 +0000
Message-ID: <86249.rc417102907@nixpkgs.nixlore.dev>
In-Reply-To: <86249.patch.78cba5ac1e08@nixpkgs.nixlore.dev>
References: <86249@nixpkgs.nixlore.dev> <86249.patch.78cba5ac1e08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86249#discussion_r417102907
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman.nix b/nixos/modules/virtualisation/podman.nix
> @@ -77,25 +90,16 @@ in
> [...]
> -    ]
> -    ++ lib.optional cfg.dockerCompat dockerCompat;
> +    environment.systemPackages = [ (pkgs.podman.override { inherit (cfg) extraPackages; }) ]
> +      ++ lib.optional cfg.dockerCompat dockerCompat;
>  
>      environment.etc."containers/libpod.conf".text = ''
>        cni_plugin_dir = ["${pkgs.cni-plugins}/bin/"]
>        cni_config_dir = "/etc/cni/net.d/"

This is the default, I guess we can remove it.
