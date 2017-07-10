From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: complete remake of postfix service
Date: Mon, 10 Jul 2017 09:17:04 +0000
Message-ID: <27276.rc126370891@nixpkgs.nixlore.dev>
In-Reply-To: <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
References: <27276@nixpkgs.nixlore.dev> <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27276#discussion_r126370891
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -25,149 +26,275 @@ let
> [...]
> +      wakeupUnusedComponent = mkOption {
> +        type = types.bool;
> +        example = false;
> +        description = ''
> +          If set to <literal>false</literal> the component will only be woken
> +          up if it is used. This is equivalent to postfix' notion of adding a
> +          question mark behind the wakeup time in
> +          <filename>master.cf</filename>

This is admitting it's a leaky abstraction and I still need to read postfix documentation to figure out exactly what "woken up" means. 

A more high level configuration method would simply ask the user how much mail they expect to be processing. E.g., ISP level, hobby level, etc. and it could depend on various hardware classes to determine a lot of settings.
