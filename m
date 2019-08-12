From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus2: replace alertmanagerURL with new alertmanagers option
Date: Mon, 12 Aug 2019 00:18:33 +0000
Message-ID: <66476.rc312761439@nixpkgs.nixlore.dev>
In-Reply-To: <66476.patch.543f219b30c9@nixpkgs.nixlore.dev>
References: <66476@nixpkgs.nixlore.dev> <66476.patch.543f219b30c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66476#discussion_r312761439
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -738,11 +734,23 @@ in {
> [...]
>        };
>  
> -      alertmanagerURL = mkOption {
> -        type = types.listOf types.str;
> +      alertmanagers = mkOption {
> +        type = types.listOf types.attrs;
> +        example = literalExample ''
> +          [ {

(nitpick) Isn't it sufficient to write the expression directly without `literalExample`? (Definetely not a blocker for this, just wondering as I did this in the past and it worked perfectly fine :) )
