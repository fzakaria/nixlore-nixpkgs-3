From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] DNS related changes
Date: Mon, 23 Jan 2017 09:36:56 +0000
Message-ID: <21999.rc97280057@nixpkgs.nixlore.dev>
In-Reply-To: <21999.patch.f9abc9ada746@nixpkgs.nixlore.dev>
References: <21999@nixpkgs.nixlore.dev> <21999.patch.f9abc9ada746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21999#discussion_r97280057
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnschain.nix b/nixos/modules/services/networking/dnschain.nix
> @@ -32,77 +40,139 @@ in
> [...]
> 
>    ###### implementation
> 
> -  config = mkIf cfg.dnschain.enable {
> +  config = mkIf cfg.enable {
> 
> -    services.namecoind.enable = true;
> +    services.dnsmasq.servers = optionals cfgs.dnsmasq.resolveDNSChainQueries

as explained above. remove the cfgs.dnsmasq.resolveDNSChainQueries option and add this config snippet unconditionally.
