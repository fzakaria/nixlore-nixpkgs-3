From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nat: substitute iptables for compat under nftables
Date: Sat, 18 Apr 2020 12:32:16 +0000
Message-ID: <85462.rc410692026@nixpkgs.nixlore.dev>
In-Reply-To: <85462@nixpkgs.nixlore.dev>
References: <85462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85462#discussion_r410692026
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -324,8 +324,12 @@ in
>  
>        package = mkOption {
>          type = types.package;
> -        default = pkgs.iptables;
> -        defaultText = "pkgs.iptables";
> +        default = if config.networking.nftables.enable

How about doing `networking.firewall.package = mkDefault pkgs.iptables-nftables-compat;` in `networking.nftables` module?
