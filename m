From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wordpress: create module to replace the httpd subservice
Date: Sat, 22 Jun 2019 10:37:48 +0000
Message-ID: <62175.rc296441769@nixpkgs.nixlore.dev>
In-Reply-To: <62175.patch.aa05aad47029@nixpkgs.nixlore.dev>
References: <62175@nixpkgs.nixlore.dev> <62175.patch.aa05aad47029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62175#discussion_r296441769
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -0,0 +1,363 @@
> [...]
> +      if ( !defined('ABSPATH') )
> +        define('ABSPATH', dirname(__FILE__) . '/');
> +
> +      require_once(ABSPATH . 'wp-settings.php');
> +    ?>
> +  '';
> +
> +  siteOpts = { lib, ... }:

Like this: `{ lib, name, ... }:`

Which you can then use to define a default hostName:
```nix
{ lib, name, ... }: {
  options = ...;
  config.virtualHost.hostName = mkDefault name;
}
```
