From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: complete remake of postfix service
Date: Mon, 10 Jul 2017 09:26:24 +0000
Message-ID: <27276.rc126372816@nixpkgs.nixlore.dev>
In-Reply-To: <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
References: <27276@nixpkgs.nixlore.dev> <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27276#discussion_r126372816
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -25,149 +26,275 @@ let
> [...]
> +  headerCheckOptions = { ... }:
> +  {
> +    options = {
> +      pattern = mkOption {
> +        type = types.str;
> +        default = "/^.*/";
> +        example = "/^X-Mailer:/";
> +        description = "A regexp pattern matching the header";

In which formal language can one write this regexps, because I know at least 5 different ones. As such this is ambiguous and again I would need to read the implementation of this module to use it.
