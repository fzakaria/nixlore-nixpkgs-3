From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/virtualisation.podman: Init module
Date: Mon, 20 Apr 2020 21:15:46 +0000
Message-ID: <85604.rc411697424@nixpkgs.nixlore.dev>
In-Reply-To: <85604.patch.43f383c46472@nixpkgs.nixlore.dev>
References: <85604@nixpkgs.nixlore.dev> <85604.patch.43f383c46472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85604#discussion_r411697424
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman.nix b/nixos/modules/virtualisation/podman.nix
> @@ -0,0 +1,186 @@
> [...]
> +      pkgs.utillinux # nsenter
> +      pkgs.iptables
> +    ]
> +    ++ lib.optional cfg.dockerCompat dockerCompat;
> +
> +    environment.etc."containers/libpod.conf".text = ''
> +      cni_plugin_dir = ["${pkgs.cni-plugins}/bin/"]
> +      cni_config_dir = "/etc/cni/net.d/"

IIRC `cni-plugins`, etc. doesn't work with rootless so could make this optional, might not be worth the effort though.
