From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] DNS related changes
Date: Mon, 23 Jan 2017 09:31:06 +0000
Message-ID: <21999.rc97279133@nixpkgs.nixlore.dev>
In-Reply-To: <21999.patch.f9abc9ada746@nixpkgs.nixlore.dev>
References: <21999@nixpkgs.nixlore.dev> <21999.patch.f9abc9ada746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21999#discussion_r97279133
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnschain.nix b/nixos/modules/services/networking/dnschain.nix
> @@ -3,23 +3,31 @@
> [...]
> -    host = 127.0.0.1
> -    port=8088
> -    tlsPort=4443
> +    host = ${cfg.api.hostname}
> +    port = ${toString cfg.api.port}
> +    tlsPort = ${toString cfg.api.tlsPort}
> +
> +    [namecoin]

The [namecoin] section should be added in dnschain config by assigning `services.dnschain.extraConfig` in `nixos/modules/services/networking/namecoind.nix`. There is no reason for `nixos/modules/services/networking/dnschain.nix` to use variables named `cfg.namecoin.configFile` and (above all) `cfgs.namecoind.enable`
