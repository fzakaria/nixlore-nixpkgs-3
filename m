From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuntox: init at 0.0.8
Date: Sat, 08 Sep 2018 22:24:46 +0000
Message-ID: <32823.rc216142188@nixpkgs.nixlore.dev>
In-Reply-To: <32823.patch.683fd1dbfef5@nixpkgs.nixlore.dev>
References: <32823@nixpkgs.nixlore.dev> <32823.patch.683fd1dbfef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32823#discussion_r216142188
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tuntox.nix b/nixos/modules/services/networking/tuntox.nix
> @@ -0,0 +1,108 @@
> [...]
> +        default = [];
> +        description = "Whitelisted Tox IDs. If empty, id whitelisting will be disabled";
> +      };
> +
> +      secret = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        description = "Shared secret used for connection authentication";

It might be good to point out that this secret will be world readable when inserted in the Nix store. Can this optionally be done with a secretFile that is stored outside the nix store?
