From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable work variant firewall with iptables-compat
Date: Tue, 20 Aug 2019 11:00:56 +0000
Message-ID: <66953.rc315628148@nixpkgs.nixlore.dev>
In-Reply-To: <66953.rc315472432@nixpkgs.nixlore.dev>
References: <66953@nixpkgs.nixlore.dev> <66953.rc315472432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66953#discussion_r315628148
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -31,21 +31,35 @@ in
> [...]
>  
> +      package = mkOption {
> +        default = pkgs.fail2ban;
> +        type = types.package;
> +        description = "The fail2ban package to use for running the fail2ban service.";
> +      };
> +
> +      packageFirewall = mkOption {

To change the fail2ban service modification later, I will need the packageFirewall option.
Example my variant fail2ban (corrections required) - https://github.com/Izorkin/nur-packages/blob/master/modules/services/fail2ban.nix
