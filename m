From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Invidious: init
Date: Sat, 31 Aug 2019 01:22:01 +0000
Message-ID: <67664.rc319706160@nixpkgs.nixlore.dev>
In-Reply-To: <67664.patch.3af5a3730134@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev> <67664.patch.3af5a3730134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664#discussion_r319706160
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
> @@ -0,0 +1,156 @@
> [...]
> +in {
> +
> +  options.services.invidious = {
> +    enable = lib.mkEnableOption "Invidious";
> +
> +    settings =
> +      let jsonType = with lib.types; nullOr (oneOf
> +        [ bool str int (listOf jsonType) (attrsOf jsonType) ] );

I didn't know this was possibile. How does a recursive type shows up in the manual?
