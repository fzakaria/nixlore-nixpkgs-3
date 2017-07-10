From: "uwap" <uwap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: complete remake of postfix service
Date: Mon, 10 Jul 2017 09:10:30 +0000
Message-ID: <27276.rc126369625@nixpkgs.nixlore.dev>
In-Reply-To: <27276.rc126368946@nixpkgs.nixlore.dev>
References: <27276@nixpkgs.nixlore.dev> <27276.rc126368946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27276#discussion_r126369625
X-GitHub-Login: uwap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -25,149 +26,275 @@ let
> [...]
> +  masterCfOptions = { options, config, name, ... }: {
> +    options = {
> +      name = mkOption {
> +        type = types.str;
> +        default = name;
> +        example = "smtp";
> +        description = ''
> +          The name of the service to run. Defaults to the attribute set key.

Would you be ok with a copy of the service description from the man page of postfix here?
