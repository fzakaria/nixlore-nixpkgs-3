From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] security.acme: added reload and restart lists for sytemd targets
Date: Mon, 29 Jan 2018 14:49:09 +0000
Message-ID: <34388.rc164451770@nixpkgs.nixlore.dev>
In-Reply-To: <34388.patch.2e6775ea6e72@nixpkgs.nixlore.dev>
References: <34388@nixpkgs.nixlore.dev> <34388.patch.2e6775ea6e72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34388#discussion_r164451770
X-GitHub-Login: zimbatm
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

`postfix.service` is used in both examples. Which one is needed for postfix and can we find a different common example for the other-one?
