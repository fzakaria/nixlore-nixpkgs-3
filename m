From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add optional pam_kwallet5 integration
Date: Wed, 15 Feb 2017 18:59:17 +0000
Message-ID: <22813.rc101355218@nixpkgs.nixlore.dev>
In-Reply-To: <22813.patch.463e90273fba@nixpkgs.nixlore.dev>
References: <22813@nixpkgs.nixlore.dev> <22813.patch.463e90273fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22813#discussion_r101355218
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -212,6 +212,15 @@ let
> [...]
>        };
>  
> +      enableKwallet = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = ''
> +          Enable pam_kwallet to automatically unlock user KDE Wallets
> +          upon login (if their wallet password matches their login password)

What happens if this is enabled, but my wallet password does not match my login password?
