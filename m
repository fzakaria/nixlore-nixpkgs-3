From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnschain: disable DNSSEC for namecoin TLDs
Date: Sat, 24 Aug 2019 08:24:01 +0000
Message-ID: <58204.rc317350127@nixpkgs.nixlore.dev>
In-Reply-To: <58204.rc312756850@nixpkgs.nixlore.dev>
References: <58204@nixpkgs.nixlore.dev> <58204.rc312756850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58204#discussion_r317350127
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnschain.nix b/nixos/modules/services/networking/dnschain.nix
> @@ -136,10 +136,18 @@ in
> [...]
> -      };
> +    services.pdns-recursor = mkIf cfgs.pdns-recursor.resolveDNSChainQueries {
> +      forwardZones =
> +        { bit = "127.0.0.1:${toString cfg.dns.port}";
> +          dns = "127.0.0.1:${toString cfg.dns.port}";
> +        };
> +      extraConfig =''
> +        lua-config-file=${pkgs.writeText "lua.conf" ''

I'm not sure if you got the notification because of another github outage: I have made a PR implementing the `settings` options: #67251.
