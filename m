From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Fri, 31 May 2019 23:42:11 +0000
Message-ID: <62153.rc289579379@nixpkgs.nixlore.dev>
In-Reply-To: <62153.patch.49302dc5937e@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev> <62153.patch.49302dc5937e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#discussion_r289579379
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -39,215 +37,242 @@ let
> [...]
> -      };
> +    allowPointToPoint = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description= ''
> +        Whether to use POINTTOPOINT interfaces. Might make mDNS unreliable due to usually large
> +        latencies with such links and opens a potential security hole by allowing mDNS access from Internet
> +        connections. Use with care and YMMV!

```suggestion
        connections.
```

Can be confusing to use an acronym like that. What's stated before describes this well anyway.
