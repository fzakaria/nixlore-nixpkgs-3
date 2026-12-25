From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] any2nix-{api, website}: init
Date: Fri, 25 Dec 2026 20:35:00 +0000
Message-ID: <607358.rc5057017288@nixpkgs.nixlore.dev>
In-Reply-To: <607358.patch.049b09886b79@nixpkgs.nixlore.dev>
References: <607358@nixpkgs.nixlore.dev> <607358.patch.049b09886b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607358#discussion_r5057017288
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225203500.hk9xCs33KfwYxuji552I6AtKjuKeDba7BulCR-L3HUg@z>

> diff --git a/nixos/modules/services/misc/any2nix-api.nix b/nixos/modules/services/misc/any2nix-api.nix
> @@ -0,0 +1,90 @@
> [...]
> +      description = ''
> +        The IP address on which any2nix-api listens.
> +      '';
> +    };
> +
> +    port = lib.mkOption {
> +      type = lib.types.port;
> +      default = 3000;

both of these default to `3000`, is that intentional / are these not meant to be used together?
