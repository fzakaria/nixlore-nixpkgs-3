From: "sdier" <sdier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow duosec to be used in nixos as a pam module.
Date: Mon, 18 Feb 2019 06:26:12 +0000
Message-ID: <55792.rc257569290@nixpkgs.nixlore.dev>
In-Reply-To: <55792.rc257541895@nixpkgs.nixlore.dev>
References: <55792@nixpkgs.nixlore.dev> <55792.rc257541895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55792#discussion_r257569290
X-GitHub-Login: sdier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -354,7 +354,7 @@ let
>              || cfg.enableGnomeKeyring
>              || cfg.googleAuthenticator.enable
>              || cfg.duoSecurity.enable)) ''
> -              auth required pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} likeauth
> +              auth requisite pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} likeauth

Yeah, I forgot to change the comment, if folks end up agreeing I will edit the comment, but can wait until they get a chance to look.

I think requisite brings the right behavior when used in conjunction with additional challenge/response modules -- the behavior before this change isn't what I would have wanted. (if password was incorrect, required modules after this line were still being executed)
