From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pam_gnupg: init at fbd75b7
Date: Thu, 09 Jan 2020 10:01:43 +0000
Message-ID: <77002.rc364650845@nixpkgs.nixlore.dev>
In-Reply-To: <77002.patch.12faef6c34db@nixpkgs.nixlore.dev>
References: <77002@nixpkgs.nixlore.dev> <77002.patch.12faef6c34db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77002#discussion_r364650845
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -361,12 +361,15 @@ let
> [...]
> +	    || config.security.pam.enableGnupg
>              || cfg.pamMount
>              || cfg.enableKwallet
>              || cfg.enableGnomeKeyring
>              || cfg.googleAuthenticator.enable
>              || cfg.duoSecurity.enable)) ''
>                auth required pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} likeauth
> +	      ${optionalString config.security.pam.enableGnupg

It seems you are mixing tabs and spaces here because the columns do not align.
