From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxychains: init
Date: Thu, 03 Sep 2020 16:18:03 +0000
Message-ID: <86225.rc483100427@nixpkgs.nixlore.dev>
In-Reply-To: <86225@nixpkgs.nixlore.dev>
References: <86225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86225#discussion_r483100427
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/proxychains.nix b/nixos/modules/services/security/proxychains.nix
> @@ -0,0 +1,184 @@
> [...]
> +    ${cfg.tcpReadTimeOut}
> +    ${cfg.tcpConnectTimeOut}
> +    ${cfg.localnet}
> +    ${cfg.proxies}
> +    ${cfg.extraConfig}
> +  '';
> +
> +  proxyOptions = {

Looking at the [sample config file](https://github.com/haad/proxychains/blob/master/src/proxychains.conf) (which I think would be great to put in proxychains `$out`), you can also pass a password, which is missing here yet.
