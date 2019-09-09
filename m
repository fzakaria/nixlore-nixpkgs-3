From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable work variant firewall with iptables-compat
Date: Mon, 09 Sep 2019 16:52:23 +0000
Message-ID: <66953.rc322347347@nixpkgs.nixlore.dev>
In-Reply-To: <66953.patch.ffa80e75b7a9@nixpkgs.nixlore.dev>
References: <66953@nixpkgs.nixlore.dev> <66953.patch.ffa80e75b7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66953#discussion_r322347347
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -331,6 +331,16 @@ in
>            '';
>        };
>  
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.iptables;
> +        example = pkgs.iptables-compat;

I think we can reconsider using `iptables-nft` by default if `nftables` is enabled.
