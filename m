From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxychains: init
Date: Tue, 08 Sep 2020 08:07:32 +0000
Message-ID: <86225.rc484729798@nixpkgs.nixlore.dev>
In-Reply-To: <86225.rc483106304@nixpkgs.nixlore.dev>
References: <86225@nixpkgs.nixlore.dev> <86225.rc483106304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86225#discussion_r484729798
X-GitHub-Login: sorki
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

Not sure how to call the option - `services.tor.client.proxychains.enable`?

Looks like additional pitfall when you want to use proxychains with Tor - the sample `proxychains.conf` has Tor proxy enabled as well and we only enable it when `tor.client` is enabled.
