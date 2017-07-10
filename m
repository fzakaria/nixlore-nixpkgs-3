From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: complete remake of postfix service
Date: Mon, 10 Jul 2017 09:30:51 +0000
Message-ID: <27276.rc126373851@nixpkgs.nixlore.dev>
In-Reply-To: <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
References: <27276@nixpkgs.nixlore.dev> <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27276#discussion_r126373851
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -395,6 +544,14 @@ in
>          ";
>        };
> 
> +      virtualMapType = mkOption {
> +        type = types.enum ["hash" "regexp" "pcre"];
> +        default = "hash";
> +        description = ''
> +          What type of virtual alias map file to use. Use <literal>"regexp"</literal> for regular expressions.

I would have to consult postfix documentation to make a choice here.
