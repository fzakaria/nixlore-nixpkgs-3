From: "sdier" <sdier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow duosec to be used in nixos as a pam module.
Date: Sun, 24 Feb 2019 14:04:04 +0000
Message-ID: <55792.rc259622277@nixpkgs.nixlore.dev>
In-Reply-To: <55792.rc257541895@nixpkgs.nixlore.dev>
References: <55792@nixpkgs.nixlore.dev> <55792.rc257541895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55792#discussion_r259622277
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

Ok, this is ready for review again, thanks!
