From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: make enabling SSL port-specific
Date: Thu, 27 Jul 2017 01:32:03 +0000
Message-ID: <27426.rc129736563@nixpkgs.nixlore.dev>
In-Reply-To: <27426.rc129725056@nixpkgs.nixlore.dev>
References: <27426@nixpkgs.nixlore.dev> <27426.rc129725056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27426#discussion_r129736563
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -70,12 +66,24 @@ with lib;
> [...]
>        default = false;
>        description = "Whether to enable SSL (https) support.";
>      };
>  
> +    onlySSL = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = "Whether to enable SSL (https) support and reject plain (http) connections.";

I think you mixed up this one.
