From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxychains: init
Date: Thu, 03 Sep 2020 16:27:58 +0000
Message-ID: <86225.rc483106860@nixpkgs.nixlore.dev>
In-Reply-To: <86225@nixpkgs.nixlore.dev>
References: <86225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86225#discussion_r483106860
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/proxychains.nix b/nixos/modules/services/security/proxychains.nix
> @@ -0,0 +1,184 @@
> [...]
> +      (mkDefault [{
> +        type = "socks4";
> +        host = "127.0.0.1";
> +        port = 9050;
> +      }]);
> +
> +    environment.etc."proxychains.conf".text = configFile;
> +    environment.systemPackages = [ pkgs.proxychains ];

`proxychain` is under `services.*`, but I don't see any service being defined. If it isn't a service it should be under `programs.*` instead.
