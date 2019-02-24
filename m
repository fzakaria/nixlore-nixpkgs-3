From: "sdier" <sdier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow duosec to be used in nixos as a pam module.
Date: Sun, 24 Feb 2019 14:49:56 +0000
Message-ID: <55792.rc259624274@nixpkgs.nixlore.dev>
In-Reply-To: <55792.rc259623896@nixpkgs.nixlore.dev>
References: <55792@nixpkgs.nixlore.dev> <55792.rc259623896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55792#discussion_r259624274
X-GitHub-Login: sdier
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

I've changed it to say security.duosec options -- is this better?
