From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnschain: disable DNSSEC for namecoin TLDs
Date: Mon, 12 Aug 2019 14:34:30 +0000
Message-ID: <58204.rc312956893@nixpkgs.nixlore.dev>
In-Reply-To: <58204.rc312756850@nixpkgs.nixlore.dev>
References: <58204@nixpkgs.nixlore.dev> <58204.rc312756850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58204#discussion_r312956893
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

That would be great yeah, you could even deprecate the `extraConfig` option in favor of `settings`. With only such a new option, it would be possible to (at runtime) generate a file by concatenating all `lua-config-file` assignments if you feel like implementing it.

Otherwise a `luaConfigText` option would work too, which just sets `lua-config-file = mkDefault (pkgs.writeText "config.lua" luaConfigText)`, meaning assignments to `lua-config-file` by the user will be able to override this.
