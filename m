From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add enableRemoteAccess option
Date: Thu, 13 Feb 2020 22:06:49 +0000
Message-ID: <79559.rc379146267@nixpkgs.nixlore.dev>
In-Reply-To: <79559.rc379124846@nixpkgs.nixlore.dev>
References: <79559@nixpkgs.nixlore.dev> <79559.rc379124846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79559#discussion_r379146267
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -14,6 +14,18 @@ let
>  
>    isLocalAddress = x: substring 0 3 x == "::1" || substring 0 9 x == "127.0.0.1";
>  
> +  remote =
> +    optionalString (cfg.enableRemoteAccess) ''
> +    remote-control:
> +      control-enable: ${if cfg.enableRemoteAccess then "yes" else "no"}

I reflected about it while writing it but thought "better safe than sorry". In hindsight I see it only adds unnecessary computation. 
Fixed.
