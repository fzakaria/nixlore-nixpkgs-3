From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add option to grant additional capabilities to containers
Date: Wed, 21 Sep 2016 21:06:41 +0000
Message-ID: <18823.rc79932761@nixpkgs.nixlore.dev>
In-Reply-To: <18823.patch.82f0c7ae2811@nixpkgs.nixlore.dev>
References: <18823@nixpkgs.nixlore.dev> <18823.patch.82f0c7ae2811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18823#discussion_r79932761
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -367,6 +370,16 @@ in
> [...]
>  
> +            additionalCapabilities = mkOption {
> +              type = types.listOf types.str;
> +              default = [];
> +              example = [ "CAP_NET_ADMIN" "CAP_MKNOD" ];
> +              description = ''
> +                Grant additional capabilities to the container.  See the
> +                capabilities(7) man page for a list of capabilities.

I would also mention `systemd-nspawn(1)`, because it explains, which capabilities are granted by default.
