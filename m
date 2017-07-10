From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: complete remake of postfix service
Date: Mon, 10 Jul 2017 09:31:31 +0000
Message-ID: <27276.rc126373995@nixpkgs.nixlore.dev>
In-Reply-To: <27276.rc126369798@nixpkgs.nixlore.dev>
References: <27276@nixpkgs.nixlore.dev> <27276.rc126369798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27276#discussion_r126373995
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -25,149 +26,275 @@ let
> [...]
> +      privileged = mkOption {
> +        type = types.bool;
> +        example = true;
> +        description = "";
> +      };
> 
> -      smtp_use_tls = yes
> +      chroot = mkOption {

Since these options correspond one-to-one to the ones supported by Postfix's config file, I believe it's unnecessary to provide a comprehensive user manual for every one of them. Reading the NixOS man page is no substitute for reading Postfix documentation -- and it shouldn't try to be. I think it would be very nice if the documentation for those options could hyperlink to the appropriate documentation of Postfix, but duplicating that documentation in our module systems feels like overkill to me.
