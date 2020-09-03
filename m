From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxychains: init
Date: Thu, 03 Sep 2020 16:15:44 +0000
Message-ID: <86225.rc483098996@nixpkgs.nixlore.dev>
In-Reply-To: <86225@nixpkgs.nixlore.dev>
References: <86225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86225#discussion_r483098996
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/proxychains.nix b/nixos/modules/services/security/proxychains.nix
> @@ -0,0 +1,184 @@
> [...]
> +    ${optionalString cfg.proxyDNS "proxy_dns"}
> +    ${optionalString cfg.quietMode "quiet_mode"}
> +    ${cfg.remoteDNSSubnet}
> +    ${cfg.tcpReadTimeOut}
> +    ${cfg.tcpConnectTimeOut}
> +    ${cfg.localnet}
> +    ${cfg.proxies}
> +    ${cfg.extraConfig}

Does it make sense to have an `extraConfig` at the end? From looking at the config file, it doesn't seem like anything other than proxies can go after the `[ProxyList]` section.
