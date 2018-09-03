From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud module: init
Date: Mon, 03 Sep 2018 11:38:50 +0000
Message-ID: <44994.rc214660634@nixpkgs.nixlore.dev>
In-Reply-To: <44994.rc214568515@nixpkgs.nixlore.dev>
References: <44994@nixpkgs.nixlore.dev> <44994.rc214568515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44994#discussion_r214660634
X-GitHub-Login: globin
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

Whoops, nice find!
