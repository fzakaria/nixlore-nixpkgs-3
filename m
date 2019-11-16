From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/calibre-server: Add address configuration
Date: Sat, 16 Nov 2019 14:01:23 +0000
Message-ID: <73110.rc347092857@nixpkgs.nixlore.dev>
In-Reply-To: <73110.rc347074698@nixpkgs.nixlore.dev>
References: <73110@nixpkgs.nixlore.dev> <73110.rc347074698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73110#discussion_r347092857
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/calibre-server.nix b/nixos/modules/services/misc/calibre-server.nix
> @@ -13,20 +13,34 @@ in
> [...]
>        };
>  
> -    };
> +      listenAddress = mkOption {
> +        default = "::";
> +        example = "127.0.0.1";
> +        description = ''
> +          The interface on which to listen for connections. The value "::" will

Could do - I was keeping it inline with the upstream documentation for now, but don't feel strongly either way.
