From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: complete remake of postfix service
Date: Mon, 10 Jul 2017 09:21:33 +0000
Message-ID: <27276.rc126371819@nixpkgs.nixlore.dev>
In-Reply-To: <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
References: <27276@nixpkgs.nixlore.dev> <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27276#discussion_r126371819
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -25,149 +26,275 @@ let
> [...]
> +          By default it's the attribute <option>name</option>.
> +        '';
> +      };
> +
> +      args = mkOption {
> +        type = types.listOf types.str;
> +        default = [];
> +        example = [ "-o" "smtp_helo_timeout=5" ];

I think if anyone *requires* this to do something the NixOS module is not actually a module.
