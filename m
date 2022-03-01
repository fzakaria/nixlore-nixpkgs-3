From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx service: add nested locations support
Date: Tue, 01 Mar 2022 01:18:54 +0000
Message-ID: <40303.rc816376447@nixpkgs.nixlore.dev>
In-Reply-To: <40303.patch.36ee2688d059@nixpkgs.nixlore.dev>
References: <40303@nixpkgs.nixlore.dev> <40303.patch.36ee2688d059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40303#discussion_r816376447
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/location-options.nix b/nixos/modules/services/web-servers/nginx/location-options.nix
> @@ -111,6 +112,21 @@ with lib;
>        '';
>      };
>  
> +    locations = mkOption {
> +      type = types.attrsOf (types.hideSubTree (types.submodule self));

The `hideSubTree` hack is not necessary anymore thanks to @roberth with https://github.com/NixOS/nixpkgs/pull/143207/commits/64dfd983df61d9c427ac01d0d25b8d2f26b4c3d5. Now you can do

```suggestion
      type = types.attrsOf (types.submodule self);
      visible = "shallow";
```
