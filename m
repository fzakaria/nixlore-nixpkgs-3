From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxychains: init
Date: Thu, 03 Sep 2020 16:27:07 +0000
Message-ID: <86225.rc483106304@nixpkgs.nixlore.dev>
In-Reply-To: <86225@nixpkgs.nixlore.dev>
References: <86225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86225#discussion_r483106304
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/proxychains.nix b/nixos/modules/services/security/proxychains.nix
> @@ -0,0 +1,184 @@
> [...]
> +        Option `services.proxychains.chain.length`
> +        only makes sense with `services.proxychains.chain.type` = "random".
> +      '';
> +    };
> +
> +    services.proxychains.proxies = mkIf config.services.tor.client.enable
> +      (mkDefault [{
> +        type = "socks4";

I don't think this should be in this module, but rather in the tor one, and maybe behind an enable option
