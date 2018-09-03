From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud module: init
Date: Mon, 03 Sep 2018 03:16:01 +0000
Message-ID: <44994.rc214568616@nixpkgs.nixlore.dev>
In-Reply-To: <44994.rc214568515@nixpkgs.nixlore.dev>
References: <44994@nixpkgs.nixlore.dev> <44994.rc214568515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44994#discussion_r214568616
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -0,0 +1,371 @@
> [...]
> +      };
> +
> +      services.phpfpm = {
> +        phpOptions = phpOptionsExtensions;
> +        phpPackage = pkgs.php71;
> +        pools.nextcloud = let
> +          phpAdminValues = concatStringsSep "\n" (flip mapAttrsToList phpOptions
> +            (k: v: "php_admin_value[${k}] = ${v}"));

Actually, it's due the literal `k = v` here: https://github.com/NixOS/nixpkgs/pull/44994/files#diff-fc6e7fa5e8f92a630f0738fa2fc4e9faR20 :sweat_smile:
