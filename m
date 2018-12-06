From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Thu, 06 Dec 2018 15:47:47 +0000
Message-ID: <51566.rc239503544@nixpkgs.nixlore.dev>
In-Reply-To: <51566.patch.be5ad774bff3@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev> <51566.patch.be5ad774bff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#discussion_r239503544
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -193,7 +202,8 @@ let
>        };
>  
>        makeHomeDir = mkOption {
> -        default = false;
> +        # this needs to be enabled if GoogleOSLogin is enabled
> +        default = config.security.pam.enableGoogleOSLogin;

This affects all `security.pam.services.<name?>.makeHomeDir`.

Do we want to do that only for logins over ssh, not when switching to that user via different means?
Does that even make a difference, or is it more of a philosophical question?
