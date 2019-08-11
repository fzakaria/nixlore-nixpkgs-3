From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnschain: disable DNSSEC for namecoin TLDs
Date: Sun, 11 Aug 2019 23:18:35 +0000
Message-ID: <58204.rc312758736@nixpkgs.nixlore.dev>
In-Reply-To: <58204.rc312756850@nixpkgs.nixlore.dev>
References: <58204@nixpkgs.nixlore.dev> <58204.rc312756850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58204#discussion_r312758736
X-GitHub-Login: infinisil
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

That's actually a good demonstration for https://github.com/NixOS/rfcs/pull/42 as to why `extraConfig`s are bad, because in this case this causes a backwards incompatibility really hard to work around.

Do you think it's worth introducing an additional option like `luaConfigText` to let users at least work around this? `lua-config-file` assignments by users would have to be manually changed to be in `luaConfigText`, which gets merged by concatenation into a single file for the final `lua-config-file` setting.
