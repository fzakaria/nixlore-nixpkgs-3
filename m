From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Postsrsd: additional configuration
Date: Thu, 24 Nov 2016 22:49:08 +0000
Message-ID: <19933.rc89550613@nixpkgs.nixlore.dev>
In-Reply-To: <19933.rc85749227@nixpkgs.nixlore.dev>
References: <19933@nixpkgs.nixlore.dev> <19933.rc85749227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19933#discussion_r89550613
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -20,17 +20,29 @@ in {
> [...]
> -        description = "Secret keys used for signing and verification";
> +      separator = mkOption {
> +        type = types.enum ["-" "=" "+"];
> +        default = "=";
> +        description = "First separator character in generated addresses";
>        };
>  
> +      # bindAddress = mkOption {

ok, then please add a comment with something like `uncomment if $version is released`
