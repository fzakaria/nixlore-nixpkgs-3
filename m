From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] DNS related changes
Date: Mon, 23 Jan 2017 16:09:58 +0000
Message-ID: <21999.rc97351838@nixpkgs.nixlore.dev>
In-Reply-To: <21999.rc97280057@nixpkgs.nixlore.dev>
References: <21999@nixpkgs.nixlore.dev> <21999.rc97280057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21999#discussion_r97351838
X-GitHub-Login: rnhmjoj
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

I don't know, it doesn't look like a good idea to add these without the user knowing: it should be something optional. If it's really bad to have options defined in a different file then I may drop this entirely.
