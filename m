From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-container: support bridge and port forwarding for imperative nixos-container
Date: Sat, 03 Dec 2016 05:44:29 +0000
Message-ID: <20869.rc90751530@nixpkgs.nixlore.dev>
In-Reply-To: <20869.rc90751100@nixpkgs.nixlore.dev>
References: <20869@nixpkgs.nixlore.dev> <20869.rc90751100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20869#discussion_r90751530
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -318,6 +319,16 @@ let
>        '';
>      };
>  
> +    hostPort = mkOption {
> +      type = types.nullOr types.string;

Okay, then I think the `example` and description attributes are clearly misleading, because `Allow port forwarding...` sounds like if it is a boolean option. I'd flesh this out as a submodule to avoid future need of deprecation once we want to remove the stringly typed one.

Also, doesn't this make more sense to be a list? What if you want to forward several ports (which I think is not uncommon)?
