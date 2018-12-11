From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Tue, 11 Dec 2018 21:22:23 +0000
Message-ID: <51566.rc240795572@nixpkgs.nixlore.dev>
In-Reply-To: <51566.patch.be5ad774bff3@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev> <51566.patch.be5ad774bff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#discussion_r240795572
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -77,6 +77,15 @@ let
>          '';
>        };
>  
> +      googleOsLoginAuth = mkOption {
> +        default = config.security.pam.enableGoogleOsLogin;

This does only make sense for `/etc/pam.d/sshd`, so better make that default to false and let `security.googleOSLogin.enable` enable `security.pam.services.sshd.googleOsLoginAuth`.
