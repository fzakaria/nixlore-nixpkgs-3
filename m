From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Tue, 07 Aug 2018 09:37:59 +0000
Message-ID: <44556.rc208163517@nixpkgs.nixlore.dev>
In-Reply-To: <44556.rc207997976@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.rc207997976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208163517
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,210 @@
> [...]
> +      }
> +      '';
> +      type = with types; (attrsOf (submodule ({ ... }: {
> +        options = {
> +          service = mkOption {
> +            type = nullOr str;
> +            default = null;
> +            description = "The service on which to perform &lt;action> after fetching.";

Fixed in https://github.com/NixOS/nixpkgs/pull/44556/commits/a94946e1505852aa7d8e0e7700af74e38c38819b
