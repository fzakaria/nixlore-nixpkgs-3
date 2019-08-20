From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable work variant firewall with iptables-compat
Date: Tue, 20 Aug 2019 01:15:55 +0000
Message-ID: <66953.rc315472432@nixpkgs.nixlore.dev>
In-Reply-To: <66953.r276888257@nixpkgs.nixlore.dev>
References: <66953@nixpkgs.nixlore.dev> <66953.r276888257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66953#discussion_r315472432
X-GitHub-Login: aanderse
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

Do we actually need a `package` option for the firewall here given we already have `networking.firewall.package` option? I would have thought that using `config.networking.firewall.package` in this module would be enough.
