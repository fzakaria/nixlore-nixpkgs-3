From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Invidious: init
Date: Sat, 31 Aug 2019 02:00:57 +0000
Message-ID: <67664.rc319707404@nixpkgs.nixlore.dev>
In-Reply-To: <67664.rc319706160@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev> <67664.rc319706160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664#discussion_r319707404
X-GitHub-Login: infinisil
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

Good point, it doesn't, because it gives infinite recursion first :). I added a commit to fix this by overriding the description.
