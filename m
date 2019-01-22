From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor pam-u2f: add keysPath, verbose, fix docs about u2f_keys path
Date: Tue, 22 Jan 2019 02:37:25 +0000
Message-ID: <11886.rc249625219@nixpkgs.nixlore.dev>
In-Reply-To: <11886.patch.b5fbc0528d0d@nixpkgs.nixlore.dev>
References: <11886@nixpkgs.nixlore.dev> <11886.patch.b5fbc0528d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11886#discussion_r249625219
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -37,12 +37,11 @@ let
>        };
>  
>        u2fAuth = mkOption {
> -        default = config.security.pam.enableU2F;
> +        default = config.security.pam.u2f.enable;

can you please update https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/rename.nix to reflect this rename?
