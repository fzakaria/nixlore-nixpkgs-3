From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxychains: init
Date: Thu, 03 Sep 2020 16:24:08 +0000
Message-ID: <86225.rc483104403@nixpkgs.nixlore.dev>
In-Reply-To: <86225@nixpkgs.nixlore.dev>
References: <86225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86225#discussion_r483104403
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/proxychains.nix b/nixos/modules/services/security/proxychains.nix
> @@ -0,0 +1,184 @@
> [...]
> +      localnet = mkOption {
> +        type = types.str;
> +        default = "127.0.0.0/255.0.0.0";
> +        description = "By default enable localnet for loopback address ranges.";
> +      };
> +
> +      proxies = mkOption {
> +        type = types.listOf (types.submodule proxyOptions);

Don't use `listOf`, because it doesn't allow changing definitions. Use `attrsOf` instead.
