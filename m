From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Postsrsd: additional configuration
Date: Mon, 31 Oct 2016 14:30:03 +0000
Message-ID: <19933.rc85749227@nixpkgs.nixlore.dev>
In-Reply-To: <19933.patch.12813bcab43c@nixpkgs.nixlore.dev>
References: <19933@nixpkgs.nixlore.dev> <19933.patch.12813bcab43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19933#discussion_r85749227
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

what's about this option here?
