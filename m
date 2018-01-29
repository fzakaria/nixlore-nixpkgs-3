From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] security.acme: added reload and restart lists for sytemd targets
Date: Mon, 29 Jan 2018 15:59:59 +0000
Message-ID: <34388.rc164475374@nixpkgs.nixlore.dev>
In-Reply-To: <34388.rc164451770@nixpkgs.nixlore.dev>
References: <34388@nixpkgs.nixlore.dev> <34388.rc164451770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34388#discussion_r164475374
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -52,6 +52,36 @@ let
> [...]
> +        default = {};
> +        type = with types; submodule {
> +          options = {
> +
> +            reload = mkOption {
> +              type = types.listOf types.str;
> +              default = [];
> +              example = [ "postfix.service" ];

my main goal is `postfix.service` but maybe there are other use-cases as well.
