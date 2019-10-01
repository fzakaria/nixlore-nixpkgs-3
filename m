From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redshift: rework to use config file
Date: Tue, 01 Oct 2019 13:50:59 +0000
Message-ID: <50979.rc330068450@nixpkgs.nixlore.dev>
In-Reply-To: <50979.patch.3eb1de3fb4a3@nixpkgs.nixlore.dev>
References: <50979@nixpkgs.nixlore.dev> <50979.patch.3eb1de3fb4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50979#discussion_r330068450
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -35,42 +46,41 @@ in {
> [...]
> -        '';
> -      };
> +    settings = mkOption {
> +      type = with types; attrsOf (attrsOf (nullOr (oneOf [ str float bool int ])));
> +      default = {};
> +      description = ''
> +        The configuration to pass to redshift.
> +        See <command>man redshift</command> under the section

This is the nasty syntax for man pages: `<citerefentry><refentrytitle>redshift</refentrytitle><manvolnum>1</manvolnum></citerefentry>`
