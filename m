From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: complete remake of postfix service
Date: Mon, 10 Jul 2017 09:07:08 +0000
Message-ID: <27276.rc126368946@nixpkgs.nixlore.dev>
In-Reply-To: <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
References: <27276@nixpkgs.nixlore.dev> <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27276#discussion_r126368946
X-GitHub-Login: 0xABAB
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

This is not a self-contained description. Can I pick any name? 

What effect, if any does choosing something here have? 

If I am a user I really don't care about such concepts as attribute sets and I certainly don't want to read what the default is again, because when I do `man configuration.nix` I can already see what the default is. 

In short, please rewrite it such that is is clear what the semantics of this is without having to consult external documentation.

(All questions asked in this message are rhetorical questions.)
