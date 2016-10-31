From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Postsrsd: additional configuration
Date: Mon, 31 Oct 2016 15:48:37 +0000
Message-ID: <19933.rc85767849@nixpkgs.nixlore.dev>
In-Reply-To: <19933.rc85749227@nixpkgs.nixlore.dev>
References: <19933@nixpkgs.nixlore.dev> <19933.rc85749227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19933#discussion_r85767849
X-GitHub-Login: gkleen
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

bindAddress is available in the current [git version of postsrsd](https://github.com/roehling/postsrsd/blob/master/postsrsd.c#L222) but not [the one available via nixpkgs](https://github.com/roehling/postsrsd/blob/1.4/postsrsd.c#L207). Since I assume the option will eventually be released I thought it useful to leave it in for later inclusion.
