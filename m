From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxychains: init
Date: Thu, 03 Sep 2020 16:18:58 +0000
Message-ID: <86225.rc483101031@nixpkgs.nixlore.dev>
In-Reply-To: <86225@nixpkgs.nixlore.dev>
References: <86225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86225#discussion_r483101031
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/proxychains.nix b/nixos/modules/services/security/proxychains.nix
> @@ -0,0 +1,184 @@
> [...]
> +        type = types.str;
> +        description = "Proxy host or IP address.";
> +      };
> +
> +      port = mkOption {
> +        type = types.port;
> +        description = "Proxy port";
> +        apply = builtins.toString;

Don't use `apply`, it prevents other modules from reusing module options values. Instead use `toString` where `port` is used. Same for all the other uses of `apply`.
