From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow duosec to be used in nixos as a pam module.
Date: Sun, 24 Feb 2019 14:43:43 +0000
Message-ID: <55792.rc259623896@nixpkgs.nixlore.dev>
In-Reply-To: <55792.patch.096e66a8ad39@nixpkgs.nixlore.dev>
References: <55792@nixpkgs.nixlore.dev> <55792.patch.096e66a8ad39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55792#discussion_r259623896
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -131,6 +131,18 @@ let
> [...]
> +      duoSecurity = {
> +        enable = mkOption {
> +          default = false;
> +          type = types.bool;
> +          description = ''
> +            If set, use the Duo Security pam module
> +            <literal>pam_duo</literal> for authentication.  Requires
> +            configuration of <literal>duo-unix</literal> package options.

What does "Requires configuration of `duo-unix` package options." mean? There's no such option in NixOS.
