From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow duosec to be used in nixos as a pam module.
Date: Mon, 18 Feb 2019 02:25:47 +0000
Message-ID: <55792.rc257541895@nixpkgs.nixlore.dev>
In-Reply-To: <55792.patch.096e66a8ad39@nixpkgs.nixlore.dev>
References: <55792@nixpkgs.nixlore.dev> <55792.patch.096e66a8ad39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55792#discussion_r257541895
X-GitHub-Login: infinisil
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

Not sure about this, you should read the comment above (line 344-349). Also pinging the original author @obadz and another person that seems to know their ways around PAM, @flokli
